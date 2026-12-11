trigger LeadConversionTrigger on Lead(after insert, after update) {
  if (Trigger.isInsert) {
    LeadConversionTriggerHandler.afterInsert(Trigger.new);
  } else {
    LeadConversionTriggerHandler.afterUpdate(Trigger.new, Trigger.oldMap);
  }
}
