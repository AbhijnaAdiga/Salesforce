trigger ContactTrigger on Contact (before insert,after update,before update,after insert) {
    if(trigger.isInsert && trigger.isBefore){
        Contactriggerhandler.handlebeforeInsert(Trigger.New);
        Contactriggerhandler.UpdateSalutation(Trigger.New);
        Contactriggerhandler.ValidationonNumbofContacts(Trigger.New);
    }
    /*if(trigger.isUpdate && trigger.isAfter){
        Contactriggerhandler.handleAfterUpdate(Trigger.New,Trigger.oldMap);
    }*/
    if((trigger.isUpdate && trigger.isAfter)||(trigger.isInsert && trigger.isAfter)){
        Contactriggerhandler.CountofCononAcc(Trigger.New);
    }
   if(trigger.isUpdate && trigger.isAfter){
        Contactriggerhandler.handleAfterUpdateActivity(Trigger.New,Trigger.oldMap);
    }
     if(trigger.isBefore && (trigger.isUpdate||trigger.isInsert)){
        Contactriggerhandler.DuplicateEmails(Trigger.New);
    }
}