public class PlatformEventsClass {
public static void publishEvent(Account acc) {
        
        Send_Account_Data__e eventMsg = new Send_Account_Data__e(
            Account_Name__c = acc.Name,
            Account_Industry__c = acc.Industry,
            Account_Type__c = acc.Type   
        );
        
        Database.SaveResult result = EventBus.publish(eventMsg);
        
        if(result.isSuccess()) {
            System.debug('Event Published');
        }
    }
}