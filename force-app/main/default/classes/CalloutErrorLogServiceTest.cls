@isTest
public class CalloutErrorLogServiceTest {
    
    @isTest
    static void testLog() {
        Datetime now = System.now();
        CalloutErrorLogService.log('Message', 'Stack Trace', now);

        List<CalloutErrorLog__c> logs = [SELECT Id, Message__c, StackTrace__c, Timestamp__c FROM CalloutErrorLog__c];
        System.assert(!logs.isEmpty(), 'Log should have been returned.');
        System.assertEquals(1, logs.size(), 'Only one log should have been returned.');
        System.assertEquals('Message', logs.get(0).Message__c, 'Log Message do not match.');
        System.assertEquals('Stack Trace', logs.get(0).StackTrace__c, 'Log Stack Trace do not match.');
        System.assertEquals(now, logs.get(0).Timestamp__c, 'Log Timestamp do not match.');
        
    }

    @isTest
    static void testLogNoParams() {

        CalloutErrorLogService.log(null, null, null);

        List<CalloutErrorLog__c> logs = [SELECT Id, Message__c, StackTrace__c, Timestamp__c FROM CalloutErrorLog__c];
        System.assert(!logs.isEmpty(), 'Log should have been returned.');
        System.assertEquals(1, logs.size(), 'Only one log should have been returned.');
        
    }
}
