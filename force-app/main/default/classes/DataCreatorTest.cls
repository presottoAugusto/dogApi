@isTest
public class DataCreatorTest {
    
    @isTest
    static void testCreateRecord() {
        User u = (User)DataCreator.createRecord(User.SObjectType, new Map<Schema.SObjectField , Object>());
        System.assert(u != null, 'A Record should have been created.');
    }

    @isTest
    static void testCreateRecords() {
        List<FavoriteDog__c> favDogs = (List<FavoriteDog__c>)DataCreator.createRecordList(FavoriteDog__c.SObjectType, 
                                                                                        new Map<Schema.SObjectField , Object> {
                                                                                            FavoriteDog__c.Breed__c => 'Breed {!index}',
                                                                                            FavoriteDog__c.SubBreed__c => 'SubBreed {!index}',
                                                                                            FavoriteDog__c.PhotoURL__c => 'http://imgTest/{!index}'
                                                                                        }, 2);
        System.assert(!favDogs.isEmpty(), 'Records should have been created.');
        System.assert(favDogs.size() == 2, 'Two Records should have been created.');
    }
}
