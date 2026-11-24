trigger AccountTrigger on Account (after update,before Insert,before update,after Insert,before Delete) {
    if(Trigger.isAfter && Trigger.isUpdate){
        //AccountTriggerHandler.HandleAfterUpdate(Trigger.New,Trigger.oldMap);
        //AccountTriggerHandler.HandleAfterUpdateActivities(Trigger.New,Trigger.oldMap);
        //AccountTriggerHandler.AfterUpdateOpportunity(Trigger.New);
        AccountTriggerHandler.UpdateRelatedContact(Trigger.New,Trigger.oldMap);
        AccountTriggerHandler.UpdateRelatedOpportunity(Trigger.New,Trigger.oldMap);
        AccountTriggerHandler.CreateRelatedContact(Trigger.New,Trigger.oldMap);
        AccountTriggerHandler.CloseOpportunity(Trigger.New,Trigger.oldMap);
        System.debug('List:'+' '+JSON.serializePretty(Trigger.New));
        System.debug('Map:'+' '+JSON.serializePretty(Trigger.oldMap));
    }
    if(Trigger.isbefore && Trigger.isDelete){
       AccountTriggerHandler.BeforeDelete(Trigger.Old);
        AccountTriggerHandler.PreventDeleteUponOppStatus(Trigger.Old);
        AccountTriggerHandler.PreventDeleteAccIsActive(Trigger.Old);
    }
    
    /*if(Trigger.isbefore && (Trigger.isUpdate || Trigger.isInsert)){
        AccountTriggerHandler.BeforeInsertUpdate(Trigger.New);
        
    }
    if(Trigger.isAfter && (Trigger.isUpdate || Trigger.isInsert)){
        AccountTriggerHandler.AfterInsertUpdate(Trigger.New,Trigger.oldMap);
    }
     if(Trigger.isbefore && Trigger.isUpdate){
        AccountTriggerHandler.AfterBeforeUpdate(Trigger.New,Trigger.oldMap);
    }*/
    if(Trigger.isbefore && Trigger.isInsert){
        AccountTriggerHandler.UpdateRating(Trigger.New);
        AccountTriggerHandler.DuplicateNameCheck(Trigger.New);
    }
    if(Trigger.isafter && Trigger.isInsert){
        System.enqueueJob(new QueueableApexclass(Trigger.New));
        System.enqueueJob(new CaseQueueableApexClass(Trigger.New));
    }
}