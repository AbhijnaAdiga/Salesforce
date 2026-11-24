public class CaseTriggerHandler {
    public static void CaseCount(List<Case> newRec){
        Integer count=0;
        Set<Id> accIds = new Set<Id>();
        for(Case cs:newRec){
           accIds.add(cs.AccountId);
        }
        List<Case> cslst = [Select Id,AccountId FROM Case where AccountId IN:accIds];
        Map<Id,Integer> accCase = new Map<Id,Integer>();
        for(Case cslt:cslst){
            accCase.put(cslt.AccountId,accCase.containsKey(cslt.AccountId) ? accCase.get(cslt.AccountId)+1 : 1);
        }
        for(Case caserec:newRec){
            count = accCase.get(caserec.AccountId);
        }
        List<Task> tsklst = new List<Task>();
        if(count>2){
            for(Case caserecord:newRec){
            Task tsk=new Task();
            tsk.subject='Follow Up Needed on Case!';
            tsk.WhatId=caserecord.AccountId;
            tsk.Status='More Than 2 Cases got created';
            tsk.Priority='Normal';
            tsklst.add(tsk);
                System.debug(tsklst);
            }
        }
        insert tsklst;
    }
}