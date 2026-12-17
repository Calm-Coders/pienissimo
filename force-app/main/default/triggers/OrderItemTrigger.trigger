trigger OrderItemTrigger on OrderItem(
  before update,
  after insert,
  after update
) {
  if (Trigger.isBefore && Trigger.isUpdate) {
    CreditNoteLifecycleHandler.checkOrderItems(Trigger.new, Trigger.oldMap);
    PaymentReversalService.updateLineReversalFlags(Trigger.new, Trigger.oldMap);
  }

  if (Trigger.isAfter) {
    if (Trigger.isInsert) {
      OrderItemTriggerHandler.afterInsert(Trigger.new);
    }

    if (Trigger.isUpdate) {
      OrderItemTriggerHandler.afterUpdate(Trigger.new, Trigger.oldMap);
    }
  }
}
