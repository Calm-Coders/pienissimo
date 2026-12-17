public without sharing class OrderTriggerHandler {
  private static final String CONFIRMED_STATUS = 'Incassato';
  private static final String INITIAL_TICKET_STATUS = 'Ordinato';
  private static final String AVAILABLE_TICKET_STATUS = 'Disponibile';
  private static final String OPPORTUNITY_WON_STAGE = 'Chiusa/Vinta';
  private static final String TICKET_RECORD_TYPE_DEVELOPER_NAME = 'Ticket';
  private static Id ticketRecordTypeId;

  private class TicketGenerationException extends Exception {
  }

  public static void beforeInsert(List<Order> newOrders) {
    copyOriginOrdersFromOpportunities(newOrders);
    Boolean needsDefaultAgent = false;
    Set<Id> quoteIds = new Set<Id>();
    Set<Id> accountIds = new Set<Id>();
    for (Order orderRecord : newOrders) {
      if (
        orderRecord.Origine__c == 'WooCommerce' &&
        orderRecord.OpportunityId == null
      ) {
        needsDefaultAgent = true;
      }
      if (orderRecord.Quote__c != null) {
        quoteIds.add(orderRecord.Quote__c);
      } else if (orderRecord.AccountId != null) {
        accountIds.add(orderRecord.AccountId);
      }
    }

    String defaultAgentCode = needsDefaultAgent
      ? IntegrationNotificationConfigService.getDefaultAgentCode('WooCommerce')
      : null;

    Map<Id, Quote> quotesById = new Map<Id, Quote>();
    if (!quoteIds.isEmpty()) {
      quotesById = new Map<Id, Quote>(
        [
          SELECT Codice_Agente_Esterno__c
          FROM Quote
          WHERE Id IN :quoteIds
        ]
      );
    }

    Map<Id, Account> accountsById = new Map<Id, Account>();
    if (!accountIds.isEmpty()) {
      accountsById = new Map<Id, Account>(
        [
          SELECT Codice_Agente_Esterno__c
          FROM Account
          WHERE Id IN :accountIds
        ]
      );
    }

    for (Order orderRecord : newOrders) {
      if (
        orderRecord.Origine__c == 'WooCommerce' &&
        orderRecord.OpportunityId == null &&
        String.isNotBlank(defaultAgentCode)
      ) {
        orderRecord.Codice_Agente__c = defaultAgentCode;
        continue;
      }
      if (orderRecord.Quote__c != null) {
        Quote quoteRecord = quotesById.get(orderRecord.Quote__c);
        orderRecord.Codice_Agente__c = quoteRecord == null
          ? null
          : quoteRecord.Codice_Agente_Esterno__c;
        continue;
      }

      Account accountRecord = accountsById.get(orderRecord.AccountId);
      orderRecord.Codice_Agente__c = accountRecord == null
        ? null
        : accountRecord.Codice_Agente_Esterno__c;
    }
  }

  private static void copyOriginOrdersFromOpportunities(List<Order> newOrders) {
    Set<Id> opportunityIds = new Set<Id>();
    for (Order orderRecord : newOrders) {
      if (
        orderRecord.OpportunityId != null &&
        orderRecord.Ordine_di_Origine__c == null
      ) {
        opportunityIds.add(orderRecord.OpportunityId);
      }
    }
    if (opportunityIds.isEmpty()) {
      return;
    }
    Map<Id, Opportunity> opportunitiesById = new Map<Id, Opportunity>(
      [
        SELECT Id, Ordine_di_Origine__c
        FROM Opportunity
        WHERE Id IN :opportunityIds
      ]
    );
    for (Order orderRecord : newOrders) {
      Opportunity source = opportunitiesById.get(orderRecord.OpportunityId);
      if (orderRecord.Ordine_di_Origine__c == null && source != null) {
        orderRecord.Ordine_di_Origine__c = source.Ordine_di_Origine__c;
      }
    }
  }

  public static void afterInsert(List<Order> newOrders) {
    OrderMexalIntegrationService.enqueueForCreatedOrders(newOrders);
    closeWonOpportunitiesForConfirmedOrders(newOrders, null);
  }

  public static void afterUpdate(
    List<Order> newOrders,
    Map<Id, Order> oldOrderMap
  ) {
    closeWonOpportunitiesForConfirmedOrders(newOrders, oldOrderMap);
    makeTicketsAvailableForCollectedOrdersWithoutTranches(
      newOrders,
      oldOrderMap
    );
  }

  private static void makeTicketsAvailableForCollectedOrdersWithoutTranches(
    List<Order> orders,
    Map<Id, Order> oldOrderMap
  ) {
    Set<Id> collectedOrderIds = new Set<Id>();

    for (Order orderRecord : orders) {
      Order oldOrder = oldOrderMap == null
        ? null
        : oldOrderMap.get(orderRecord.Id);

      if (
        orderRecord.Status == CONFIRMED_STATUS &&
        oldOrder != null &&
        oldOrder.Status != CONFIRMED_STATUS
      ) {
        collectedOrderIds.add(orderRecord.Id);
      }
    }

    if (collectedOrderIds.isEmpty()) {
      return;
    }

    for (OrderItem trancheLine : [
      SELECT OrderId
      FROM OrderItem
      WHERE
        OrderId IN :collectedOrderIds
        AND Tranche__c != NULL
        AND Nota_Credito__c = NULL
    ]) {
      collectedOrderIds.remove(trancheLine.OrderId);
    }

    if (collectedOrderIds.isEmpty()) {
      return;
    }

    List<Asset> ticketUpdates = new List<Asset>();
    for (Asset ticket : [
      SELECT Id
      FROM Asset
      WHERE
        Order_Product__r.OrderId IN :collectedOrderIds
        AND Order_Product__r.Nota_Credito__c = NULL
        AND RecordType.DeveloperName = :TICKET_RECORD_TYPE_DEVELOPER_NAME
        AND Status = :INITIAL_TICKET_STATUS
    ]) {
      ticketUpdates.add(
        new Asset(
          Id = ticket.Id,
          Status = AVAILABLE_TICKET_STATUS,
          Fattura_Pagata__c = true
        )
      );
    }

    if (!ticketUpdates.isEmpty()) {
      update ticketUpdates;
    }
  }

  private static void closeWonOpportunitiesForConfirmedOrders(
    List<Order> orders,
    Map<Id, Order> oldOrderMap
  ) {
    Set<Id> opportunityIds = new Set<Id>();

    for (Order orderRecord : orders) {
      Order oldOrder = oldOrderMap == null
        ? null
        : oldOrderMap.get(orderRecord.Id);

      if (
        orderRecord.OpportunityId != null &&
        orderRecord.Status == CONFIRMED_STATUS &&
        (oldOrder == null ||
        oldOrder.Status != CONFIRMED_STATUS)
      ) {
        opportunityIds.add(orderRecord.OpportunityId);
      }
    }

    closeWonOpportunities(opportunityIds);
  }

  // OI-69, changed 2026-11-13: the Opportunity is won at the first payment
  // received on any line of its order, no longer only at Incassato.
  public static void closeWonOpportunitiesForPaidOrders(Set<Id> orderIds) {
    if (orderIds == null || orderIds.isEmpty()) {
      return;
    }

    Set<Id> opportunityIds = new Set<Id>();
    for (Order orderRecord : [
      SELECT OpportunityId
      FROM Order
      WHERE Id IN :orderIds AND OpportunityId != NULL
    ]) {
      opportunityIds.add(orderRecord.OpportunityId);
    }

    closeWonOpportunities(opportunityIds);
  }

  private static void closeWonOpportunities(Set<Id> opportunityIds) {
    if (opportunityIds == null || opportunityIds.isEmpty()) {
      return;
    }

    List<Opportunity> opportunitiesToUpdate = new List<Opportunity>();
    for (Opportunity opportunityRecord : [
      SELECT Id, StageName
      FROM Opportunity
      WHERE Id IN :opportunityIds AND StageName != :OPPORTUNITY_WON_STAGE
    ]) {
      opportunitiesToUpdate.add(
        new Opportunity(
          Id = opportunityRecord.Id,
          StageName = OPPORTUNITY_WON_STAGE
        )
      );
    }

    if (!opportunitiesToUpdate.isEmpty()) {
      update opportunitiesToUpdate;
    }
  }

  public static void createTicketsForOrderLines(List<OrderItem> orderLines) {
    Set<Id> orderLineIds = new Set<Id>();
    for (OrderItem line : orderLines) {
      if (line.Id != null) {
        orderLineIds.add(line.Id);
      }
    }

    if (orderLineIds.isEmpty()) {
      return;
    }

    List<OrderItem> sourceOrderLines = [
      SELECT
        Id,
        OrderId,
        Quantity,
        Product2Id,
        Product2.Name,
        Product2.Genera_Biglietto__c,
        Order.AccountId,
        Order.EffectiveDate
      FROM OrderItem
      WHERE Id IN :orderLineIds
    ];

    if (sourceOrderLines.isEmpty()) {
      return;
    }

    Map<Id, List<BundleComponent__c>> componentsByBundleId = getComponentsByBundleId(
      sourceOrderLines
    );
    List<TicketSource> ticketSources = buildTicketSources(
      sourceOrderLines,
      componentsByBundleId
    );

    if (ticketSources.isEmpty()) {
      return;
    }

    assignCampaigns(ticketSources);

    Set<Id> orderItemIds = new Set<Id>();
    Set<Id> productIds = new Set<Id>();
    for (TicketSource source : ticketSources) {
      orderItemIds.add(source.orderItemId);
      productIds.add(source.productId);
    }

    Map<String, Integer> existingTicketCounts = new Map<String, Integer>();
    for (AggregateResult result : [
      SELECT
        Order_Product__c orderLineId,
        Product2Id productId,
        COUNT(Id) ticketCount
      FROM Asset
      WHERE Order_Product__c IN :orderItemIds AND Product2Id IN :productIds
      GROUP BY Order_Product__c, Product2Id
    ]) {
      existingTicketCounts.put(
        ticketKey((Id) result.get('orderLineId'), (Id) result.get('productId')),
        (Integer) result.get('ticketCount')
      );
    }

    List<Asset> ticketsToInsert = new List<Asset>();
    Id assetTicketRecordTypeId = getTicketRecordTypeId();

    for (TicketSource source : ticketSources) {
      Integer existingTicketCount = existingTicketCounts.containsKey(
          ticketKey(source.orderItemId, source.productId)
        )
        ? existingTicketCounts.get(
            ticketKey(source.orderItemId, source.productId)
          )
        : 0;

      for (
        Integer sequence = existingTicketCount + 1;
        sequence <= source.quantity;
        sequence++
      ) {
        ticketsToInsert.add(
          new Asset(
            Name = buildTicketName(source.productName, sequence),
            RecordTypeId = assetTicketRecordTypeId,
            Status = INITIAL_TICKET_STATUS,
            AccountId = source.accountId,
            Product2Id = source.productId,
            Campaign__c = source.campaignId,
            Order_Product__c = source.orderItemId,
            Fattura_Pagata__c = false
          )
        );
      }
    }

    if (!ticketsToInsert.isEmpty()) {
      insert ticketsToInsert;
      EventInvitationService.ensureForAssets(ticketsToInsert);
    }
  }

  private static Map<Id, List<BundleComponent__c>> getComponentsByBundleId(
    List<OrderItem> orderLines
  ) {
    Set<Id> productIds = new Set<Id>();
    for (OrderItem line : orderLines) {
      if (line.Product2Id != null) {
        productIds.add(line.Product2Id);
      }
    }

    Map<Id, List<BundleComponent__c>> componentsByBundleId = new Map<Id, List<BundleComponent__c>>();
    if (productIds.isEmpty()) {
      return componentsByBundleId;
    }

    for (BundleComponent__c component : [
      SELECT
        Bundle__c,
        Product__c,
        Product__r.Name,
        Product__r.Genera_Biglietto__c,
        Quantity__c
      FROM BundleComponent__c
      WHERE Bundle__c IN :productIds
    ]) {
      if (!componentsByBundleId.containsKey(component.Bundle__c)) {
        componentsByBundleId.put(
          component.Bundle__c,
          new List<BundleComponent__c>()
        );
      }

      componentsByBundleId.get(component.Bundle__c).add(component);
    }

    return componentsByBundleId;
  }

  private static List<TicketSource> buildTicketSources(
    List<OrderItem> orderLines,
    Map<Id, List<BundleComponent__c>> componentsByBundleId
  ) {
    List<TicketSource> sources = new List<TicketSource>();

    for (OrderItem line : orderLines) {
      Integer orderQuantity = wholeNumber(line.Quantity);
      if (
        orderQuantity <= 0 ||
        line.Product2Id == null ||
        line.Order == null ||
        line.Order.AccountId == null
      ) {
        continue;
      }

      List<BundleComponent__c> components = componentsByBundleId.get(
        line.Product2Id
      );

      if (components != null && !components.isEmpty()) {
        for (BundleComponent__c component : components) {
          if (
            component.Product__c == null ||
            component.Product__r == null ||
            component.Product__r.Genera_Biglietto__c != true
          ) {
            continue;
          }

          Integer componentQuantity = wholeNumber(component.Quantity__c);
          if (componentQuantity <= 0) {
            continue;
          }

          sources.add(
            new TicketSource(
              line.Id,
              line.Order.AccountId,
              line.Order.EffectiveDate,
              component.Product__c,
              component.Product__r.Name,
              orderQuantity * componentQuantity
            )
          );
        }

        continue;
      }

      if (line.Product2.Genera_Biglietto__c == true) {
        sources.add(
          new TicketSource(
            line.Id,
            line.Order.AccountId,
            line.Order.EffectiveDate,
            line.Product2Id,
            line.Product2.Name,
            orderQuantity
          )
        );
      }
    }

    return sources;
  }

  private static void assignCampaigns(List<TicketSource> ticketSources) {
    Set<Id> productIds = new Set<Id>();
    Date minOrderDate;
    Date maxOrderDate;

    for (TicketSource source : ticketSources) {
      if (source.productId != null) {
        productIds.add(source.productId);
      }

      if (source.orderDate == null) {
        throw new TicketGenerationException(
          'Data ordine mancante: impossibile determinare la campagna del biglietto.'
        );
      }

      minOrderDate = minOrderDate == null ||
        source.orderDate < minOrderDate
        ? source.orderDate
        : minOrderDate;
      maxOrderDate = maxOrderDate == null ||
        source.orderDate > maxOrderDate
        ? source.orderDate
        : maxOrderDate;
    }

    if (productIds.isEmpty()) {
      return;
    }

    List<Mappatura_Edizione__c> mappings = [
      SELECT Prodotto__c, Data_Inizio__c, Data_Fine__c, Campagna__c
      FROM Mappatura_Edizione__c
      WHERE
        Attiva__c = TRUE
        AND Prodotto__c IN :productIds
        AND Data_Inizio__c <= :maxOrderDate
        AND Data_Fine__c >= :minOrderDate
    ];

    for (TicketSource source : ticketSources) {
      List<Mappatura_Edizione__c> matches = new List<Mappatura_Edizione__c>();

      for (Mappatura_Edizione__c mapping : mappings) {
        if (
          mapping.Prodotto__c == source.productId &&
          mapping.Data_Inizio__c <= source.orderDate &&
          mapping.Data_Fine__c >= source.orderDate
        ) {
          matches.add(mapping);
        }
      }

      if (matches.isEmpty()) {
        throw new TicketGenerationException(
          'Nessuna mappatura edizione trovata per il prodotto ' +
            source.productName +
            ' alla data ordine ' +
            String.valueOf(source.orderDate) +
            '.'
        );
      }

      if (matches.size() > 1) {
        throw new TicketGenerationException(
          'Mappature edizione sovrapposte per il prodotto ' +
            source.productName +
            ' alla data ordine ' +
            String.valueOf(source.orderDate) +
            '.'
        );
      }

      source.campaignId = matches[0].Campagna__c;
    }
  }

  private static Integer wholeNumber(Decimal value) {
    return value == null ? 0 : value.intValue();
  }

  private static String ticketKey(Id orderItemId, Id productId) {
    return String.valueOf(orderItemId) + ':' + String.valueOf(productId);
  }

  private class TicketSource {
    private Id orderItemId;
    private Id accountId;
    private Date orderDate;
    private Id productId;
    private String productName;
    private Integer quantity;
    private Id campaignId;

    private TicketSource(
      Id orderItemId,
      Id accountId,
      Date orderDate,
      Id productId,
      String productName,
      Integer quantity
    ) {
      this.orderItemId = orderItemId;
      this.accountId = accountId;
      this.orderDate = orderDate;
      this.productId = productId;
      this.productName = productName;
      this.quantity = quantity;
    }
  }

  private static String buildTicketName(String productName, Integer sequence) {
    String safeProductName = String.isBlank(productName)
      ? 'Biglietto'
      : productName;

    String name = safeProductName + ' #' + String.valueOf(sequence);
    return name.length() > 80 ? name.substring(0, 80) : name;
  }

  private static Id getTicketRecordTypeId() {
    if (ticketRecordTypeId == null) {
      List<RecordType> recordTypes = [
        SELECT Id
        FROM RecordType
        WHERE
          SObjectType = 'Asset'
          AND DeveloperName = :TICKET_RECORD_TYPE_DEVELOPER_NAME
        LIMIT 1
      ];

      ticketRecordTypeId = recordTypes.isEmpty() ? null : recordTypes[0].Id;
    }

    return ticketRecordTypeId;
  }
}
