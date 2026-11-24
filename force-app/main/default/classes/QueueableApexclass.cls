public class QueueableApexclass implements queueable{
	Public list<Account> accounts;
    Public QueueableApexclass(list<Account> acclist){
        this.accounts=acclist;
    }
    Public void execute(queueablecontext QC){
        System.debug('QueueableApexJob');
        Id jobId=QC.getJobId();
        System.debug(jobId);
        for(Account acc:accounts){
            System.debug(acc.name);
        }
    }
}