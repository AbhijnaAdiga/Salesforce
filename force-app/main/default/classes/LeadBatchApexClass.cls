public class LeadBatchApexClass implements Database.Batchable<sObject>,Database.Stateful{
public integer totalrecords=0;
    public Database.QueryLocator start(Database.BatchableContext batchContext){
        return Database.getQueryLocator([SELECT LastModifiedDate, Id, Name, Status,Description FROM Lead WHERE LastModifiedDate < LAST_N_DAYS:30]);
    }
    public void execute(Database.BatchableContext batchContext,List<Lead> scope){
        for(Lead leadrec:scope){
            leadrec.Status='Closed - Not Converted';
            leadrec.Description='Updated from Batch!!';
            update scope;
            totalrecords++;
    }
    }
    public void finish(Database.BatchableContext batchContext){
        System.debug('Batch has been Executed');
        System.debug('Total Records'+totalrecords);
    }

}