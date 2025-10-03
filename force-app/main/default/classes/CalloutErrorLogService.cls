/**
 * @description       : Class to create CalloutErrorLog__c
 * @author            : Augusto Presotto
 * @group             : 
 * @last modified on  : 10-18-2022
 * @last modified by  : Augusto Presotto
**/
public class CalloutErrorLogService {
    public static void log(String message, String stackTrace, Datetime stamp) {
        try {
            DataCreator.createRecord(FavoriteDog__c.sObjectType, new Map<SObjectField, Object>{ 
                CalloutErrorLog__c.Message__c => message, 
                CalloutErrorLog__c.StackTrace__c => stackTrace, 
                CalloutErrorLog__c.Timestamp__c => stamp});
        } catch (Exception ex) {
            DataCreator.createRecord(FavoriteDog__c.sObjectType, new Map<SObjectField, Object>{ 
                CalloutErrorLog__c.Message__c => ex.getMessage(), 
                CalloutErrorLog__c.StackTrace__c => ex.getStackTraceString(), 
                CalloutErrorLog__c.Timestamp__c => System.now()});
        }
    }
}
