trigger CreditNoteTrigger on Nota_Credito__c(
  before insert,
  before update,
  before delete
) {
  CreditNoteLifecycleHandler.checkNotes(
    Trigger.isDelete ? Trigger.old : Trigger.new,
    Trigger.oldMap
  );
}
