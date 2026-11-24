trigger ApexTrigger on Account (after insert) {
    if(Trigger.isInsert && Trigger.isafter){
        AccountTriggerHandler.handleAfterInsert(Trigger.New);
    }
}