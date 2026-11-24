public class AccConRelSchedulableApex implements schedulable{
    public void execute(schedulableContext sc){
        List<Account> acclst= [Select Id FROM Account LIMIT 5];  
        System.enqueueJob(new AccConRelQueuableApexClass(acclst));
    }
}