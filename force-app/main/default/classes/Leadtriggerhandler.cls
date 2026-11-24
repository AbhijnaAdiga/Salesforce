public class Leadtriggerhandler {
@future
    public static void followuptask(Set<Id> leadId){
        List<Lead> leadrec =[Select Id,OwnerId FROM Lead where Id IN:leadId];
        List<task> tasklist = new List<task>();
        for(lead leadres:leadrec){
            task tsk = new task();
            tsk.subject='Follow Up!';
            tsk.WhoId=leadres.Id;
            tsk.Status='Not Started';
            tsk.Priority='Normal';
            tasklist.add(tsk);
        }
        insert tasklist;
    }
}