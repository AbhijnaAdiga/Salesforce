public class OpportunityLineItemTriggerHandler {
    public static void CountOfProductsonAccount(List<OpportunityLineItem> newRec,Map<Id,OpportunityLineItem> oldMap){
        Set<Id> oppId= new Set<Id>();
        for(OpportunityLineItem oppline:newRec){
            oppId.add(oppline.OpportunityId);
        }
        Map<Id,Decimal> oppMap =new Map<Id,Decimal>();
        List<Opportunity> opplst = [Select Id,AccountId FROM Opportunity where Id IN:oppId];
        for(Opportunity opp:opplst){
            oppMap.put(opp.AccountId,0);
        }
List<AggregateResult> results = [SELECT Opportunity.AccountId AccountId, COUNT(Id) oli FROM OpportunityLineItem WHERE Opportunity.AccountId IN :oppMap.keySet() GROUP BY Opportunity.AccountId];

for (AggregateResult arr : results) {
    Id accountId = (Id) arr.get('AccountId');
    Integer count = (Integer) arr.get('oli');
    oppMap.put(accountId, count);
}
        List<Account> acclst=new List<Account>();
        for(Id accId:oppMap.keySet()){
            Account acc=new Account();
            acc.Id=accId;
            acc.Products_Count__c=oppMap.get(accId);
            acclst.add(acc);
        }
        update acclst;
    }
}