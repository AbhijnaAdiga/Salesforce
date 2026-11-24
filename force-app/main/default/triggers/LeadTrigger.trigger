trigger LeadTrigger on Lead (before update,After Insert) {
    if(Trigger.isBefore && Trigger.isUpdate){
        for(Lead leadrecord: Trigger.new){
            leadrecord.Status = 'Working - Contacted';
            if(leadrecord.Industry == 'Healthcare'){
                leadrecord.leadSource='Purchased List';
                leadrecord.Primary__c  = 'Yes';
                leadrecord.SICCode__c = '12345';
            }
    }
    }
        if(Trigger.isAfter && Trigger.isInsert){
            Set<Id> leadId = new Set<Id>();
            for(Lead leadrecord: Trigger.new){
                leadId.add(leadrecord.Id);
            }
            Leadtriggerhandler.followuptask(leadId);
}

}