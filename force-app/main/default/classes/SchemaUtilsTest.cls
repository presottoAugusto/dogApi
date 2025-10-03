@isTest
public class SchemaUtilsTest {
    
    @isTest
    static void testGetSObjectDescribe() {
        Schema.DescribeSObjectResult result = SchemaUtils.getSObjectDescribe('FavoriteDog__c');
        System.assert(result != null, 'SObjectResult should have been returned.');
        System.assertEquals(FavoriteDog__c.sObjectType, result.getSobjectType(), 'SObjectType returned do not match.');
    }

    @isTest
    static void testGetSObjectDescribeInvalidObject() {
        try {
            Schema.DescribeSObjectResult result = SchemaUtils.getSObjectDescribe('DummyObject');
        } catch (SchemaUtils.InvalidSObjectTypeException ex) {
            System.assert(true, 'A Exception should have been thrown.');
            System.assertEquals('The name \'DummyObject\' is not a valid SObject name.', ex.getMessage(), 'Exception message do not match.');
        }
    }

    @isTest
    static void testIsCreateable() {
        System.assertEquals(true, SchemaUtils.isCreateable(Account.Name), 'Field account is createable, validation is invalid.');
    }
}
