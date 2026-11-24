public class LeadBatchApexScheduler implements Schedulable{
  public void execute(SchedulableContext sc){
		Database.executeBatch(new LeadBatchApexClass(),200);
    }
}