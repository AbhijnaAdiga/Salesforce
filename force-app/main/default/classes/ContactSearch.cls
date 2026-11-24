public with sharing class ContactSearch {
    @AuraEnabled(Cacheable=true)
    public static List<Contact> getContact(String searchkey) {
        return [Select Id,Name,Phone,Title FROM Contact where Name =: searchkey];
    }
}