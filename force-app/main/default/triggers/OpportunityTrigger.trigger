trigger OpportunityTrigger on Opportunity (after update,before update,before Insert,after Insert) {
	
    /* if(Trigger.isUpdate && Trigger.isbefore){
        OpportunityTriggerHandler.handlebeforeUpdate(Trigger.NEW,Trigger.oldMap);
    }*/
   if(Trigger.isInsert && Trigger.isbefore){
       // OpportunityTriggerHandler.handlebeforeInsert(Trigger.NEW);
       OpportunityTriggerHandler.OpportunityDescUpd(Trigger.NEW);
   }
    if(Trigger.isInsert && Trigger.isafter){
        //System.enqueueJob(new OpportunityQueuableClass(Trigger.NEW));
        OpportunityTriggerHandler.MaxOpportunityAmount(Trigger.NEW);
   }
    if((Trigger.isInsert && Trigger.isafter)||(Trigger.isUpdate && Trigger.isafter)){
        OpportunityTriggerHandler.SumofAllOppsonAcc(Trigger.NEW);
    }
   if(Trigger.isUpdate && Trigger.isafter){
        OpportunityTriggerHandler.NotifyUser(Trigger.NEW,Trigger.oldMap);   
    }
    if((Trigger.isInsert && Trigger.isAfter)){
       //OpportunityTriggerHandler.UpdateAccDesc(Trigger.NEW,Trigger.oldMap);
        //OpportunityTriggerHandler.SendEmailtoOwner(Trigger.NEW);
        //OpportunityTriggerHandler.UpdateContactTitle(Trigger.NEW);
   }
}