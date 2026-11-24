trigger CaseTrigger on Case (before insert,after Insert) {
    if(Trigger.isBefore && Trigger.isInsert){
        for(Case caserecord: Trigger.new){
            if(caserecord.Origin == 'Phone'){
                caserecord.Priority = 'High';
            }else{
            caserecord.Priority = 'Low';
        }
        }
    }
    if(Trigger.isafter && Trigger.isInsert){
        CaseTriggerHandler.CaseCount(Trigger.new);
    }
}