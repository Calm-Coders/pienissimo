public with sharing class AccountCreditNotesController {
  private static final Integer PAGE_SIZE = 25;

  public class CreditNotePage {
    @AuraEnabled
    public List<Nota_Credito__c> records;
    @AuraEnabled
    public Boolean hasMore;
  }

  // Read afresh on refresh, including notes created from another record page.
  @AuraEnabled
  public static CreditNotePage getCreditNotes(
    Id accountId,
    Datetime beforeCreatedDate,
    Id beforeId
  ) {
    if (
      accountId == null ||
      accountId.getSObjectType() != Account.SObjectType
    ) {
      throw new AuraHandledException(
        'Apri il componente da un Account valido.'
      );
    }
    if (
      (beforeCreatedDate == null) != (beforeId == null) ||
      (beforeId != null &&
      beforeId.getSObjectType() != Nota_Credito__c.SObjectType)
    ) {
      throw new AuraHandledException('Aggiorna la lista per continuare.');
    }

    try {
      List<Account> accounts = [
        SELECT Id
        FROM Account
        WHERE Id = :accountId
        WITH USER_MODE
        LIMIT 1
      ];
      if (accounts.isEmpty()) {
        throw new AuraHandledException('Account non disponibile.');
      }
      Integer queryLimit = PAGE_SIZE + 1;
      CreditNotePage page = new CreditNotePage();
      // The order remains the source of the Account relationship. USER_MODE
      // enforces record access and field permissions on the notes and orders.
      if (beforeCreatedDate == null) {
        page.records = [
          SELECT
            Id,
            Name,
            Ordine__c,
            Ordine__r.OrderNumber,
            Stato__c,
            Totale__c,
            CreatedDate
          FROM Nota_Credito__c
          WHERE Ordine__r.AccountId = :accountId
          WITH USER_MODE
          ORDER BY CreatedDate DESC, Id DESC
          LIMIT :queryLimit
        ];
      } else {
        page.records = [
          SELECT
            Id,
            Name,
            Ordine__c,
            Ordine__r.OrderNumber,
            Stato__c,
            Totale__c,
            CreatedDate
          FROM Nota_Credito__c
          WHERE
            Ordine__r.AccountId = :accountId
            AND (CreatedDate < :beforeCreatedDate
            OR (CreatedDate = :beforeCreatedDate
            AND Id < :beforeId))
          WITH USER_MODE
          ORDER BY CreatedDate DESC, Id DESC
          LIMIT :queryLimit
        ];
      }
      page.hasMore = page.records.size() > PAGE_SIZE;
      if (page.hasMore) {
        page.records.remove(PAGE_SIZE);
      }
      return page;
    } catch (QueryException error) {
      throw new AuraHandledException(
        'Impossibile leggere le note di credito. Verifica i permessi su Account, ordini e note di credito.'
      );
    }
  }
}
