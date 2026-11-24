trigger SubscribePlatformTrigger on Send_Account_Data__e (after insert) {
    Map<Id, String> accNameMap = new Map<Id, String>();
    for (Send_Account_Data__e evt : Trigger.New) {
            accNameMap.put(evt.AccountId__c, evt.Account_Name__c);
    }
    List<Opportunity> oppList = [SELECT Id, Name, AccountId,Description FROM Opportunity WHERE AccountId IN :accNameMap.keySet()];
    for (Opportunity opp : oppList) {
        opp.Description = accNameMap.get(opp.AccountId);
    }
        update oppList;
}