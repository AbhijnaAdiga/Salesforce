public class CaseQueueableApexClass implements queueable{
    Public list<Account> accounts;
    Public CaseQueueableApexClass(list<Account> acclist){
        this.accounts=acclist;
    }
    Public void execute(queueablecontext QC){
        System.debug('QueueableApexJob');
        Id jobId=QC.getJobId();
        System.debug(jobId);
        List<Case> caselist = new List<Case>();
        for(Account acc : accounts){
            Case c = new Case();
            c.AccountId = acc.Id;
            c.Status = 'Working';
            c.Origin = 'Email';
            c.Priority = 'High';
            c.Subject = 'Updated from Queueable';
            caselist.add(c);
        }
        insert caselist;
        System.enqueueJob(new TaskQueueableApexClass(caselist));
    }
}