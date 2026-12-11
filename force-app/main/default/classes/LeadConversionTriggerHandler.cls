public without sharing class LeadConversionTriggerHandler {
  private static final String NON_RISPONDE_STATUS = 'Non Risponde';
  private static final String FOLLOW_UP_TASK_SUBJECT = 'Ricontattare Lead - Non Risponde';
  private static final String FOLLOW_UP_TASK_DESCRIPTION = 'Il Lead e stato spostato in Non Risponde. Ricontattare il prospect.';
  private static final String TASK_STATUS_OPEN = 'Open';
  private static final String TASK_PRIORITY_NORMAL = 'Normal';
  private static final String QUALIFIED_STATUS = 'Qualificato';
  private static Boolean conversionJobEnqueued = false;
  private static Boolean automationBypassed = false;

  public static Boolean isWebLead(Lead leadRecord) {
    return !String.isBlank(leadRecord.Nome_Form_Origine__c) ||
      leadRecord.LeadSource == 'Website' ||
      leadRecord.LeadSource == 'Web';
  }

  public static void afterInsert(List<Lead> newLeads) {
    if (automationBypassed) {
      return;
    }
    List<Id> webLeadIds = new List<Id>();
    for (Lead leadRecord : newLeads) {
      if (!leadRecord.IsConverted && isWebLead(leadRecord)) {
        webLeadIds.add(leadRecord.Id);
      }
    }
    if (!webLeadIds.isEmpty()) {
      System.enqueueJob(new LeadConversionQueueable(webLeadIds, null, true));
    }
  }

  public static void afterUpdate(
    List<Lead> newLeads,
    Map<Id, Lead> oldLeadMap
  ) {
    if (automationBypassed) {
      return;
    }
    copyConvertedFields(newLeads, oldLeadMap);

    List<Task> followUpTasks = buildNonRispondeFollowUpTasks(
      newLeads,
      oldLeadMap
    );
    if (!followUpTasks.isEmpty()) {
      insert followUpTasks;
    }

    enqueueLeadConversions(newLeads, oldLeadMap);
  }

  public static void setAutomationBypassed(Boolean bypassed) {
    automationBypassed = bypassed == true;
  }

  private static void copyConvertedFields(
    List<Lead> newLeads,
    Map<Id, Lead> oldLeadMap
  ) {
    Map<Id, Opportunity> opportunitiesToUpdate = new Map<Id, Opportunity>();
    Map<Id, Account> accountsToUpdate = new Map<Id, Account>();
    Map<Id, String> leadEmailByAccountId = new Map<Id, String>();

    for (Lead leadRecord : newLeads) {
      Lead oldLead = oldLeadMap.get(leadRecord.Id);
      if (oldLead.IsConverted == true || leadRecord.IsConverted != true) {
        continue;
      }

      if (leadRecord.ConvertedOpportunityId != null) {
        opportunitiesToUpdate.put(
          leadRecord.ConvertedOpportunityId,
          new Opportunity(
            Id = leadRecord.ConvertedOpportunityId,
            Categoria__c = leadRecord.Categoria__c,
            Sottocategoria__c = leadRecord.Sottocategoria__c,
            UTM_Campaign__c = leadRecord.UTM_Campaign__c,
            UTM_Content__c = leadRecord.UTM_Content__c,
            UTM_Medium__c = leadRecord.UTM_Medium__c,
            UTM_Source__c = leadRecord.UTM_Source__c,
            UTM_Term__c = leadRecord.UTM_Term__c
          )
        );
      }

      if (leadRecord.ConvertedAccountId != null) {
        String normalizedEmail = normalizeEmail(leadRecord.Email);
        if (normalizedEmail != null) {
          leadEmailByAccountId.put(
            leadRecord.ConvertedAccountId,
            normalizedEmail
          );
        }

        accountsToUpdate.put(
          leadRecord.ConvertedAccountId,
          new Account(
            Id = leadRecord.ConvertedAccountId,
            Consenso_Profilazione__c = leadRecord.Consenso_Profilazione__c,
            Informativa_Privacy__c = leadRecord.Informativa_Privacy__c,
            Tipologia_Attivita_Globale__c = leadRecord.Tipologia_Attivita_Globale__c
          )
        );
      }
    }

    if (!opportunitiesToUpdate.isEmpty()) {
      update opportunitiesToUpdate.values();
    }
    if (!accountsToUpdate.isEmpty()) {
      Set<Id> convertedAccountIds = accountsToUpdate.keySet();
      for (Account accountRecord : [
        SELECT Id, Email__c, Lead_Email__c
        FROM Account
        WHERE Id IN :convertedAccountIds
      ]) {
        if (!leadEmailByAccountId.containsKey(accountRecord.Id)) {
          continue;
        }

        String leadEmail = leadEmailByAccountId.get(accountRecord.Id);
        Account accountUpdate = accountsToUpdate.get(accountRecord.Id);
        if (String.isBlank(accountRecord.Email__c)) {
          accountUpdate.Email__c = leadEmail;
        }
        if (String.isBlank(accountRecord.Lead_Email__c)) {
          accountUpdate.Lead_Email__c = leadEmail;
        }
      }

      update accountsToUpdate.values();
    }
  }

  private static List<Task> buildNonRispondeFollowUpTasks(
    List<Lead> newLeads,
    Map<Id, Lead> oldLeadMap
  ) {
    List<Task> followUpTasks = new List<Task>();
    for (Lead leadRecord : newLeads) {
      Lead oldLead = oldLeadMap.get(leadRecord.Id);
      if (
        leadRecord.IsConverted != true &&
        leadRecord.Status == NON_RISPONDE_STATUS &&
        oldLead.Status != NON_RISPONDE_STATUS
      ) {
        followUpTasks.add(
          new Task(
            ActivityDate = Date.today().addDays(2),
            Description = FOLLOW_UP_TASK_DESCRIPTION,
            IsReminderSet = true,
            OwnerId = leadRecord.OwnerId,
            Priority = TASK_PRIORITY_NORMAL,
            ReminderDateTime = System.now().addHours(48),
            Status = TASK_STATUS_OPEN,
            Subject = FOLLOW_UP_TASK_SUBJECT,
            WhoId = leadRecord.Id
          )
        );
      }
    }

    return followUpTasks;
  }

  private static void enqueueLeadConversions(
    List<Lead> newLeads,
    Map<Id, Lead> oldLeadMap
  ) {
    if (conversionJobEnqueued) {
      return;
    }

    List<Id> qualifiedLeadIds = new List<Id>();
    Map<Id, String> previousStatusByLeadId = new Map<Id, String>();
    for (Lead leadRecord : newLeads) {
      Lead oldLead = oldLeadMap.get(leadRecord.Id);
      if (
        leadRecord.IsConverted != true &&
        leadRecord.Status == QUALIFIED_STATUS &&
        oldLead.Status != QUALIFIED_STATUS
      ) {
        qualifiedLeadIds.add(leadRecord.Id);
        previousStatusByLeadId.put(leadRecord.Id, oldLead.Status);
      }
    }

    if (!qualifiedLeadIds.isEmpty()) {
      conversionJobEnqueued = true;
      System.enqueueJob(
        new LeadConversionQueueable(qualifiedLeadIds, previousStatusByLeadId)
      );
    }
  }

  private static String normalizeEmail(String email) {
    return String.isBlank(email) ? null : email.trim().toLowerCase();
  }
}
