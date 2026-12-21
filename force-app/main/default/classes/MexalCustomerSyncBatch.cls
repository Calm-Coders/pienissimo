public without sharing class MexalCustomerSyncBatch implements Database.Batchable<String>, Database.AllowsCallouts, Database.Stateful {
  private static final String FLOW_NAME = 'Mexal_Clienti_Sync';
  private static final String MANDATE_FLOW_NAME = 'Mexal_Clienti_Mandati_Sync';
  private static final Integer FALLBACK_LOOKBACK_HOURS = 24;
  // One GET per customer and at most 100 callouts per transaction.
  public static final Integer MANDATE_SCOPE = 90;

  // Null for the customer search pass; the customer codes for the mandate pass.
  private List<String> mandateCustomerCodes;
  private Set<String> matchedCustomerCodes = new Set<String>();

  public MexalCustomerSyncBatch() {
  }

  // The SEPA mandate pass: clienti/ricerca cannot return the repeated SEPA
  // fields, so the customers the search matched are read one by one (GET).
  public MexalCustomerSyncBatch(List<String> customerCodes) {
    mandateCustomerCodes = customerCodes == null
      ? new List<String>()
      : customerCodes;
  }

  public Iterable<String> start(Database.BatchableContext context) {
    if (mandateCustomerCodes != null) {
      return mandateCustomerCodes;
    }
    return new List<String>{ MexalCustomerSearchService.ACTION_NAME };
  }

  public void execute(Database.BatchableContext context, List<String> scope) {
    if (mandateCustomerCodes != null) {
      runMandateSync(scope);
      return;
    }

    Datetime syncStartedAt = System.now();

    for (String actionName : scope) {
      collectMatchedCodes(runCustomerSync(actionName, syncStartedAt));
    }
  }

  public void finish(Database.BatchableContext context) {
    if (mandateCustomerCodes == null && !matchedCustomerCodes.isEmpty()) {
      Database.executeBatch(
        new MexalCustomerSyncBatch(new List<String>(matchedCustomerCodes)),
        MANDATE_SCOPE
      );
    }
  }

  private void collectMatchedCodes(MexalCustomerSearchService.Result result) {
    if (result == null || result.mappedAccounts == null) {
      return;
    }
    for (Account account : result.mappedAccounts) {
      if (
        account.Id != null && !String.isBlank(account.Codice_Cliente_Mexal__c)
      ) {
        matchedCustomerCodes.add(account.Codice_Cliente_Mexal__c.trim());
      }
    }
  }

  private static void runMandateSync(List<String> customerCodes) {
    try {
      MexalCustomerSearchService.MandateSyncResult result = MexalCustomerSearchService.syncSepaMandates(
        customerCodes
      );
      String message =
        'Sync mandati SEPA. Codes=' +
        customerCodes.size() +
        ', read=' +
        result.customersRead +
        ', notFound=' +
        result.notFound +
        ', failedReads=' +
        result.failedReads +
        ', updated=' +
        result.updatedAccounts +
        ', failedSaves=' +
        result.failedSaves +
        '.';
      if (result.failedReads > 0 || result.failedSaves > 0) {
        MexalIntegrationLogger.logError(
          MANDATE_FLOW_NAME,
          message + ' ' + String.join(result.errors, ' | '),
          null
        );
      } else {
        MexalIntegrationLogger.logInfo(MANDATE_FLOW_NAME, message);
      }
    } catch (Exception error) {
      MexalIntegrationLogger.logError(
        MANDATE_FLOW_NAME,
        'Sync mandati SEPA fallita.',
        error
      );
    }
  }

  private static MexalCustomerSearchService.Result runCustomerSync(
    String actionName,
    Datetime syncStartedAt
  ) {
    try {
      Datetime modifiedSince = MexalSyncCursorService.getLastSuccessfulSync(
        actionName,
        FALLBACK_LOOKBACK_HOURS
      );

      MexalCustomerSearchService.Result result = MexalCustomerSearchService.searchModifiedSince(
        modifiedSince
      );

      if (isCleanSuccess(result)) {
        MexalSyncCursorService.markSuccessful(actionName, syncStartedAt);
        MexalIntegrationLogger.logInfo(FLOW_NAME, buildSuccessMessage(result));
        return result;
      }

      String failureMessage = buildFailureMessage(result);
      MexalSyncCursorService.markFailed(actionName, failureMessage);
      MexalIntegrationLogger.logError(FLOW_NAME, failureMessage, null);
      return result;
    } catch (Exception error) {
      markFailedWithoutBlockingLog(actionName, error.getMessage());
      MexalIntegrationLogger.logError(
        FLOW_NAME,
        'Sync clienti Mexal fallita.',
        error
      );
      return null;
    }
  }

  private static void markFailedWithoutBlockingLog(
    String actionName,
    String message
  ) {
    try {
      MexalSyncCursorService.markFailed(actionName, message);
    } catch (Exception ignored) {
    }
  }

  private static Boolean isCleanSuccess(
    MexalCustomerSearchService.Result result
  ) {
    return result != null &&
      result.success &&
      result.failedSaves == 0 &&
      result.ambiguousMatches == 0;
  }

  private static String buildSuccessMessage(
    MexalCustomerSearchService.Result result
  ) {
    return 'Sync clienti Mexal completata. Returned=' +
      result.customersReturned +
      ', updated=' +
      result.updatedAccounts +
      ', unmatched=' +
      result.unmatchedAccounts +
      ', requestDateTime=' +
      result.requestDateTime +
      '.';
  }

  private static String buildFailureMessage(
    MexalCustomerSearchService.Result result
  ) {
    if (result == null) {
      return 'Sync clienti Mexal fallita: risultato vuoto.';
    }

    return 'Sync clienti Mexal non completata in modo pulito. Success=' +
      String.valueOf(result.success) +
      ', statusCode=' +
      String.valueOf(result.statusCode) +
      ', returned=' +
      String.valueOf(result.customersReturned) +
      ', ambiguous=' +
      String.valueOf(result.ambiguousMatches) +
      ', failedSaves=' +
      String.valueOf(result.failedSaves) +
      ', errors=' +
      String.join(result.saveErrors, ' | ') +
      '.';
  }
}
