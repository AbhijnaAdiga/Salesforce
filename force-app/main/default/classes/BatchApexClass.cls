public class BatchApexClass implements Database.Batchable<sObject>,Database.Stateful{
	public Integer totalrecords = 0;
    public Integer successrecords =0;
    public Integer failedrecords =0;
    
    public Database.QueryLocator start(Database.BatchableContext batchContext){
        return Database.getQueryLocator([Select Id,Name,Active__c,Phone,Fax FROM Account]);
    }
    
    public void execute(Database.BatchableContext batchContext,List<Account> scope){
        for(Account acc:scope){
            acc.Description = 'Updated from Batch';
            acc.Fax = acc.Phone;
            totalrecords++;
        }
        List<Database.SaveResult> saveresult = Database.update(scope,false);
        for(Database.SaveResult sr:saveresult){
            if(sr.isSuccess()){
                successrecords++;
            }else{
                failedrecords++;
            }
        }
    }
    public void finish(Database.BatchableContext batchContext){
        System.debug('Total Records'+totalrecords);
        System.debug('Success Records'+successrecords);
        System.debug('Failed Records'+failedrecords);
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();
        Messaging.SingleEmailMessage email= new Messaging.SingleEmailMessage();
        List<String> toEmails = new List<String>();
        toEmails.add('abhijnaadiga2001@gmail.com');
        email.setSubject('Account Batch is completed!');
        email.setPlainTextBody('Account Batch is completed! and here is the list'+ totalrecords + successrecords + failedrecords);
        email.setToAddresses(toEmails);
        emails.add(email);
        List<Messaging.SendEmailResult> results = Messaging.SendEmail(emails,false);
    }
}