public class TaskQueueableApexClass implements queueable{
Public list<Case> cases;
    Public TaskQueueableApexClass(list<Case> caserec){
        this.cases=caserec;
    }
    Public void execute(queueablecontext QC){
        System.debug('TaskQueueableApexJob');
        Id jobId=QC.getJobId();
        System.debug(jobId);
        List<Task> tasklist = new List<Task>();
        for(Case caserecord : cases){
            Task tasklst = new Task();
            tasklst.WhatId=caserecord.Id;
            tasklst.Description='Updated from QueueableApex';
            tasklst.Status='In Progress';
            tasklst.Subject='URGENT TASK from QueueableApex';
            tasklist.add(tasklst);
        }
        insert tasklist;
    }
}