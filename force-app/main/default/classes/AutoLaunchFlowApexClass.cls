public class AutoLaunchFlowApexClass {
@InvocableMethod
    public static List<String> accountname(List<Id> ids){
        List<String> accname = new List<String>();
        List<Account> acclist =[Select Id,Name from Account where Id IN:ids];
        for(Account acc:acclist){
            accname.add(acc.Name);
        }
        return accname;
    }
}