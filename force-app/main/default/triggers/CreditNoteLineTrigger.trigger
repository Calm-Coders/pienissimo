trigger CreditNoteLineTrigger on Riga_Nota_Credito__c(
  before insert,
  before update,
  before delete
) {
  CreditNoteLifecycleHandler.checkLines(
    Trigger.isDelete ? Trigger.old : Trigger.new,
    Trigger.oldMap
  );
}
