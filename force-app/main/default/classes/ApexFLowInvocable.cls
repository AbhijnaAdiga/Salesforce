public class ApexFLowInvocable {
/*@InvocableMethod(label='Add task on Contact creation')
    public static void addtaskoncontact(List<inputwrapper> inputs){
        List<Task> tsklist = new List<Task>();
        for(inputwrapper inps:inputs){
            Task tsk = new Task();
            tsk.Subject='Follow up on Contact';
            tsk.status='Urgent';
            tsk.Priority='High';
            tsk.WhoId=inps.recordId;
            tsklist.add(tsk);
        }
        insert tsklist;
    }
    Public class inputwrapper{
        @InvocableVariable
        public string recordId;
    }*/
    Public class accountwrapper{
       @InvocableVariable
        public string recordId; 
    }
    @InvocableMethod(label='Get Account Details')
     public static List<String> getaccountdetails(List<accountwrapper> inputs){
         String Ids=inputs.get(0).recordId;
        List<Account> acclist = [Select Id,Name FROM Account where Id =:Ids];
         List<String> acclst = new List<String>();
        for(Account acc:acclist){
			acclst.add(acc.Name);
        }
         return acclst;
    }
}