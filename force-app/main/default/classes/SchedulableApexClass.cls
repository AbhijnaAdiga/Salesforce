public class SchedulableApexClass implements schedulable{
    public void execute(schedulableContext sc){
        System.debug('Schedulable Job is executed');
    }
}