public class CaseBatchApexClass implements Database.Batchable<sObject>,schedulable{
    public Database.QueryLocator start(Database.BatchableContext batchContext){
        return Database.getQueryLocator([Select Id,Priority,Status,Description FROM Case]);
    }
    
    public void execute(Database.BatchableContext batchContext,List<Case> scope){
        for(Case cs:scope){
            if(cs.Status == 'Escalated'){
                cs.Description = 'Updated from Batch';
                cs.Priority = 'High';
            }
        }
    }
    
    public void finish(Database.BatchableContext batchContext){
        System.debug('Batch has been Scheduled');
    }
    public void execute(SchedulableContext SC){
        Database.executeBatch(new CaseBatchApexClass(),200);
    }   
}