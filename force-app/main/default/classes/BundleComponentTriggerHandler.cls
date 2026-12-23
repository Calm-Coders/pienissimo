public without sharing class BundleComponentTriggerHandler {
  public static void handleAfterInsert(List<BundleComponent__c> newComponents) {
    rejectDuplicateProducts(newComponents);
    recalculateSpreadTotals(collectBundleIds(newComponents, null));
    recalculateTrancheTotals(collectTrancheIds(newComponents, null));
  }

  public static void handleAfterUpdate(
    List<BundleComponent__c> newComponents,
    Map<Id, BundleComponent__c> oldMap
  ) {
    rejectDuplicateProducts(newComponents);
    recalculateSpreadTotals(collectBundleIds(newComponents, oldMap.values()));
    recalculateTrancheTotals(collectTrancheIds(newComponents, oldMap));
  }

  public static void handleAfterDelete(List<BundleComponent__c> oldComponents) {
    recalculateSpreadTotals(collectBundleIds(oldComponents, null));
    recalculateTrancheTotals(collectTrancheIds(oldComponents, null));
  }

  public static void handleAfterUndelete(
    List<BundleComponent__c> newComponents
  ) {
    rejectDuplicateProducts(newComponents);
    recalculateSpreadTotals(collectBundleIds(newComponents, null));
    recalculateTrancheTotals(collectTrancheIds(newComponents, null));
  }

  private static Set<Id> collectTrancheIds(
    List<BundleComponent__c> components,
    Map<Id, BundleComponent__c> oldMap
  ) {
    Set<Id> trancheIds = new Set<Id>();
    for (BundleComponent__c component : components) {
      BundleComponent__c oldComponent = oldMap == null
        ? null
        : oldMap.get(component.Id);
      if (oldComponent != null) {
        if (
          component.Bundle_Tranch__c == oldComponent.Bundle_Tranch__c &&
          component.Spread_Price__c == oldComponent.Spread_Price__c
        ) {
          continue;
        }
        trancheIds.add(oldComponent.Bundle_Tranch__c);
      }
      trancheIds.add(component.Bundle_Tranch__c);
    }
    trancheIds.remove(null);
    return trancheIds;
  }

  // Also callable from the one-time initialization script after deployment.
  public static void recalculateTrancheTotals(Set<Id> trancheIds) {
    if (trancheIds == null || trancheIds.isEmpty()) {
      return;
    }
    // Lock before aggregating so concurrent edits of sibling components cannot
    // overwrite the total with an older view of those components.
    List<Bundle_Tranch__c> tranches = [
      SELECT Id, Totale_Netto__c
      FROM Bundle_Tranch__c
      WHERE Id IN :trancheIds
      FOR UPDATE
    ];
    if (tranches.isEmpty()) {
      return;
    }
    Set<Id> existingTrancheIds = new Map<Id, Bundle_Tranch__c>(tranches)
      .keySet();
    Map<Id, Decimal> totalsByTrancheId = new Map<Id, Decimal>();
    for (AggregateResult result : [
      SELECT Bundle_Tranch__c trancheId, SUM(Spread_Price__c) netTotal
      FROM BundleComponent__c
      WHERE Bundle_Tranch__c IN :existingTrancheIds
      GROUP BY Bundle_Tranch__c
    ]) {
      totalsByTrancheId.put(
        (Id) result.get('trancheId'),
        (Decimal) result.get('netTotal')
      );
    }
    List<Bundle_Tranch__c> updates = new List<Bundle_Tranch__c>();
    for (Bundle_Tranch__c tranche : tranches) {
      Decimal total = totalsByTrancheId.get(tranche.Id);
      if (total == null) {
        total = 0;
      }
      if (tranche.Totale_Netto__c != total) {
        updates.add(
          new Bundle_Tranch__c(Id = tranche.Id, Totale_Netto__c = total)
        );
      }
    }
    if (!updates.isEmpty()) {
      update updates;
    }
  }

  // A product may sit in many bundles, but only once within the same bundle —
  // otherwise its revenue would be double counted against that bundle.
  private static void rejectDuplicateProducts(
    List<BundleComponent__c> components
  ) {
    Set<Id> bundleIds = new Set<Id>();
    for (BundleComponent__c component : components) {
      bundleIds.add(component.Bundle__c);
    }

    Set<Id> incomingIds = new Set<Id>();
    for (BundleComponent__c component : components) {
      incomingIds.add(component.Id);
    }

    Map<Id, Set<Id>> existingProductsByBundle = new Map<Id, Set<Id>>();
    for (BundleComponent__c existing : [
      SELECT Id, Bundle__c, Product__c
      FROM BundleComponent__c
      WHERE Bundle__c IN :bundleIds AND Id NOT IN :incomingIds
    ]) {
      if (!existingProductsByBundle.containsKey(existing.Bundle__c)) {
        existingProductsByBundle.put(existing.Bundle__c, new Set<Id>());
      }
      existingProductsByBundle.get(existing.Bundle__c).add(existing.Product__c);
    }

    for (BundleComponent__c component : components) {
      Set<Id> taken = existingProductsByBundle.get(component.Bundle__c);
      if (taken == null) {
        taken = new Set<Id>();
        existingProductsByBundle.put(component.Bundle__c, taken);
      }
      if (taken.contains(component.Product__c)) {
        component.addError(
          'This product is already a component of this bundle. ' +
          'A product can belong to several bundles, but only once per bundle.'
        );
      } else {
        taken.add(component.Product__c);
      }
    }
  }

  private static Set<Id> collectBundleIds(
    List<BundleComponent__c> components,
    List<BundleComponent__c> priorVersions
  ) {
    Set<Id> bundleIds = new Set<Id>();
    for (BundleComponent__c component : components) {
      if (component.Bundle__c != null) {
        bundleIds.add(component.Bundle__c);
      }
    }
    if (priorVersions != null) {
      for (BundleComponent__c component : priorVersions) {
        if (component.Bundle__c != null) {
          bundleIds.add(component.Bundle__c);
        }
      }
    }
    return bundleIds;
  }

  private static void recalculateSpreadTotals(Set<Id> bundleIds) {
    if (bundleIds.isEmpty()) {
      return;
    }

    Map<Id, Decimal> totalsByBundleId = new Map<Id, Decimal>();
    for (Id bundleId : bundleIds) {
      totalsByBundleId.put(bundleId, 0);
    }

    for (AggregateResult row : [
      SELECT Bundle__c bundleId, SUM(Spread_Price__c) spreadTotal
      FROM BundleComponent__c
      WHERE Bundle__c IN :bundleIds
      GROUP BY Bundle__c
    ]) {
      totalsByBundleId.put(
        (Id) row.get('bundleId'),
        (Decimal) row.get('spreadTotal')
      );
    }

    List<Product2> bundlesToUpdate = new List<Product2>();
    for (Id bundleId : totalsByBundleId.keySet()) {
      Decimal spreadTotal = totalsByBundleId.get(bundleId);
      bundlesToUpdate.add(
        new Product2(
          Id = bundleId,
          Spread_Total__c = spreadTotal,
          Calculated_Bundle_Price__c = spreadTotal
        )
      );
    }

    update bundlesToUpdate;
  }
}
