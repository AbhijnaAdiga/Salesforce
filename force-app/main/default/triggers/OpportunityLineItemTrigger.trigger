trigger OpportunityLineItemTrigger on OpportunityLineItem (after insert,after update) {
OpportunityLineItemTriggerHandler.CountOfProductsonAccount(Trigger.new,Trigger.oldMap);
}