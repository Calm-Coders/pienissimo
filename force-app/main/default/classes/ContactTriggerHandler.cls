public without sharing class ContactTriggerHandler {
  private static Boolean isClearingOtherPrincipals = false;

  public static void afterInsert(List<Contact> newRecords) {
    handleAfterChange(newRecords, null);
  }

  public static void afterUpdate(
    List<Contact> newRecords,
    Map<Id, Contact> oldMap
  ) {
    if (!isClearingOtherPrincipals) {
      clearOtherPrincipalContacts(newRecords);
    }

    syncAccountPrincipalEmails(
      collectAccountsForPrincipalEmailSync(newRecords, oldMap)
    );
    syncAccountPrincipalNames(
      collectAccountsForPrincipalNameSync(newRecords, oldMap)
    );
  }

  public static void afterDelete(List<Contact> oldRecords) {
    syncAccountPrincipalEmails(collectAffectedAccountIds(null, oldRecords));
    syncAccountPrincipalNames(collectAffectedAccountIds(null, oldRecords));
  }

  public static void afterUndelete(List<Contact> newRecords) {
    handleAfterChange(newRecords, null);
  }

  private static void handleAfterChange(
    List<Contact> newRecords,
    Map<Id, Contact> oldMap
  ) {
    if (!isClearingOtherPrincipals) {
      clearOtherPrincipalContacts(newRecords);
    }

    List<Contact> oldRecords = oldMap == null
      ? null
      : new List<Contact>(oldMap.values());
    syncAccountPrincipalEmails(
      collectAffectedAccountIds(newRecords, oldRecords)
    );
    syncAccountPrincipalNames(
      collectAffectedAccountIds(newRecords, oldRecords)
    );
  }

  private static void clearOtherPrincipalContacts(List<Contact> newRecords) {
    Map<Id, Id> principalContactIdByAccountId = new Map<Id, Id>();
    for (Contact contactRecord : newRecords) {
      if (
        contactRecord.AccountId != null &&
        contactRecord.Contatto_Principale__c == true
      ) {
        principalContactIdByAccountId.put(
          contactRecord.AccountId,
          contactRecord.Id
        );
      }
    }

    if (principalContactIdByAccountId.isEmpty()) {
      return;
    }

    Set<Id> principalContactIds = new Set<Id>(
      principalContactIdByAccountId.values()
    );
    List<Contact> contactsToClear = new List<Contact>();
    for (Contact contactRecord : [
      SELECT Id
      FROM Contact
      WHERE
        AccountId IN :principalContactIdByAccountId.keySet()
        AND Contatto_Principale__c = TRUE
        AND Id NOT IN :principalContactIds
    ]) {
      contactsToClear.add(
        new Contact(Id = contactRecord.Id, Contatto_Principale__c = false)
      );
    }

    if (contactsToClear.isEmpty()) {
      return;
    }

    isClearingOtherPrincipals = true;
    try {
      update contactsToClear;
    } finally {
      isClearingOtherPrincipals = false;
    }
  }

  private static Set<Id> collectAffectedAccountIds(
    List<Contact> newRecords,
    List<Contact> oldRecords
  ) {
    Set<Id> accountIds = new Set<Id>();
    addPrincipalAccountIds(accountIds, newRecords);
    addPrincipalAccountIds(accountIds, oldRecords);
    return accountIds;
  }

  private static Set<Id> collectAccountsForPrincipalEmailSync(
    List<Contact> newRecords,
    Map<Id, Contact> oldMap
  ) {
    Set<Id> accountIds = new Set<Id>();
    if (newRecords == null || oldMap == null) {
      return accountIds;
    }

    for (Contact contactRecord : newRecords) {
      Contact oldContactRecord = oldMap.get(contactRecord.Id);
      if (oldContactRecord == null) {
        continue;
      }

      Boolean emailChanged = contactRecord.Email != oldContactRecord.Email;
      Boolean accountChanged =
        contactRecord.AccountId != oldContactRecord.AccountId;
      Boolean principalChanged =
        contactRecord.Contatto_Principale__c !=
        oldContactRecord.Contatto_Principale__c;

      if (
        contactRecord.Email == null ||
        (!emailChanged &&
        !accountChanged &&
        !principalChanged)
      ) {
        continue;
      }

      addPrincipalAccountId(accountIds, contactRecord);
      addPrincipalAccountId(accountIds, oldContactRecord);
    }

    return accountIds;
  }

  private static Set<Id> collectAccountsForPrincipalNameSync(
    List<Contact> newRecords,
    Map<Id, Contact> oldMap
  ) {
    Set<Id> accountIds = new Set<Id>();
    for (Contact contactRecord : newRecords) {
      Contact oldContactRecord = oldMap.get(contactRecord.Id);
      if (
        contactRecord.Name != oldContactRecord.Name ||
        contactRecord.FirstName != oldContactRecord.FirstName ||
        contactRecord.LastName != oldContactRecord.LastName ||
        contactRecord.Salutation != oldContactRecord.Salutation ||
        contactRecord.AccountId != oldContactRecord.AccountId ||
        contactRecord.Contatto_Principale__c !=
        oldContactRecord.Contatto_Principale__c
      ) {
        addPrincipalAccountId(accountIds, contactRecord);
        addPrincipalAccountId(accountIds, oldContactRecord);
      }
    }
    return accountIds;
  }

  // Public so existing Accounts can be initialized explicitly after deployment.
  public static void syncAccountPrincipalNames(Set<Id> accountIds) {
    if (accountIds == null || accountIds.isEmpty()) {
      return;
    }

    Map<Id, String> principalNameByAccountId = new Map<Id, String>();
    for (Contact contactRecord : [
      SELECT AccountId, Name
      FROM Contact
      WHERE AccountId IN :accountIds AND Contatto_Principale__c = TRUE
      ORDER BY LastModifiedDate DESC, CreatedDate DESC
    ]) {
      if (!principalNameByAccountId.containsKey(contactRecord.AccountId)) {
        principalNameByAccountId.put(
          contactRecord.AccountId,
          contactRecord.Name
        );
      }
    }

    List<Account> accountsToUpdate = new List<Account>();
    for (Account accountRecord : [
      SELECT Id, Nome_Contatto_Principale__c
      FROM Account
      WHERE Id IN :accountIds
    ]) {
      String principalName = principalNameByAccountId.get(accountRecord.Id);
      if (accountRecord.Nome_Contatto_Principale__c != principalName) {
        accountsToUpdate.add(
          new Account(
            Id = accountRecord.Id,
            Nome_Contatto_Principale__c = principalName
          )
        );
      }
    }
    if (!accountsToUpdate.isEmpty()) {
      update accountsToUpdate;
    }
  }

  private static void addPrincipalAccountIds(
    Set<Id> accountIds,
    List<Contact> contacts
  ) {
    if (contacts == null) {
      return;
    }

    for (Contact contactRecord : contacts) {
      addPrincipalAccountId(accountIds, contactRecord);
    }
  }

  private static void addPrincipalAccountId(
    Set<Id> accountIds,
    Contact contactRecord
  ) {
    if (
      contactRecord.AccountId != null &&
      contactRecord.Contatto_Principale__c == true
    ) {
      accountIds.add(contactRecord.AccountId);
    }
  }

  private static void syncAccountPrincipalEmails(Set<Id> accountIds) {
    if (accountIds == null || accountIds.isEmpty()) {
      return;
    }

    Map<Id, String> principalEmailByAccountId = new Map<Id, String>();
    for (Contact contactRecord : [
      SELECT AccountId, Email
      FROM Contact
      WHERE AccountId IN :accountIds AND Contatto_Principale__c = TRUE
      ORDER BY LastModifiedDate DESC, CreatedDate DESC
    ]) {
      if (!principalEmailByAccountId.containsKey(contactRecord.AccountId)) {
        principalEmailByAccountId.put(
          contactRecord.AccountId,
          contactRecord.Email
        );
      }
    }

    List<Account> accountsToUpdate = new List<Account>();
    for (Account accountRecord : [
      SELECT Id, Email_Contatto_Principale__c
      FROM Account
      WHERE Id IN :accountIds
    ]) {
      String principalEmail = principalEmailByAccountId.get(accountRecord.Id);
      if (accountRecord.Email_Contatto_Principale__c != principalEmail) {
        accountsToUpdate.add(
          new Account(
            Id = accountRecord.Id,
            Email_Contatto_Principale__c = principalEmail
          )
        );
      }
    }

    if (!accountsToUpdate.isEmpty()) {
      update accountsToUpdate;
    }
  }
}
