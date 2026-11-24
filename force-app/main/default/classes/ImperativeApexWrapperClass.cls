public with sharing class ImperativeApexWrapperClass {
    public class accwrapper{
        public String Name;
        public String Industry;
        public double CreateNContatcs;
    }
    @AuraEnabled(cacheable=true)
    public static accwrapper StudentImperativeApex(Id accountId) {
        accwrapper wrapper = new accwrapper();
        Account acc = [SELECT Id,Name,Industry,CreateNContatcs__c FROM Account WHERE Id =: accountId LIMIT 1];
        wrapper.Name=acc.Name;
        wrapper.Industry=acc.Industry;
        wrapper.CreateNContatcs=acc.CreateNContatcs__c;
        System.debug(wrapper);
        return wrapper;
    }
}