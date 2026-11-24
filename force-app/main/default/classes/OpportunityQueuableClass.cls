public class OpportunityQueuableClass implements queueable{
Public list<Opportunity> Opps;
    Public OpportunityQueuableClass(list<Opportunity> opplist){
        this.Opps=opplist;
    }
    Public void execute(queueablecontext QC){
        for(Opportunity oppList:Opps){
             List<Task> tasklistInsert = new List<Task>();
            if(oppList.StageName=='Proposal/Price Quote'){
                System.debug('StageName:'+oppList.StageName);
                Task taskRec = new Task();
                taskRec.Subject='Please Look!';
                taskRec.Priority='High';
                taskRec.OwnerId=oppList.OwnerId;
                taskRec.Description='Please Look Into this urgently!!';
                taskRec.WhatId = oppList.Id;
                tasklistInsert.add(taskRec);
        }
            System.debug(tasklistInsert);
            insert tasklistInsert;
    }
    }
}