@isTest
public class FavoriteDogServiceTest {

    private static Id queryProfileWithNoCreatePermission() {
        PermissionSet ps = [SELECT Profile.Id FROM PermissionSet WHERE IsOwnedByProfile = true AND Id IN (
                                                    SELECT ParentId FROM ObjectPermissions
                                                    WHERE PermissionsCreate = false
                                                    AND SObjectType = 'FavoriteDog__c'
                                                ) LIMIT 1];
        return ps?.Profile.Id;                                               
    } 

    private static Id queryProfileWithNoDeletePermission() {
        PermissionSet ps = [SELECT Profile.Id FROM PermissionSet WHERE IsOwnedByProfile = true AND Id IN (
                                                    SELECT ParentId FROM ObjectPermissions
                                                    WHERE PermissionsDelete = false
                                                    AND SObjectType = 'FavoriteDog__c'
                                                ) LIMIT 1];
        return ps?.Profile.Id;                                               
    } 
    
    @isTest
    static void testSaveDog() {
        
        FavoriteDogService.saveDog('Stray', 'Brazillian', 'http://testimg.com');
        List<FavoriteDog__c> dog = [SELECT Id, Breed__c, SubBreed__c, PhotoURL__c FROM FavoriteDog__c];
        System.assert(!dog.isEmpty(), 'The dog should be saved as favorite.');
        System.assertEquals(1, dog.size(), 'Only one dog should be saved as favorite.');
        System.assertEquals('Stray', dog.get(0).Breed__c, 'The dog\'s breed is not matching.');
        System.assertEquals('Brazillian', dog.get(0).SubBreed__c, 'The dog\'s sub-breed is not matching.');
        System.assertEquals('http://testimg.com', dog.get(0).PhotoURL__c, 'The dog\'s photo url is not matching.');
    }

    @isTest
    static void testSaveDogNoParams() {      
        try {
            FavoriteDogService.saveDog(null, null, null);
        } catch (Exception ex) {
            System.assertEquals('System.DmlException', ex.getTypeName(), 'A DML exception should have been thrown because we are not setting required fields. Instead got ' + ex.getTypeName());
            CalloutErrorLog__c log = [SELECT Id, Message__c, StackTrace__c FROM CalloutErrorLog__c WHERE CreatedById = :UserInfo.getUserId()];
            System.assertNotEquals(null, log, 'A Log should have been generated.'); 
            System.assertEquals(ex.getMessage(), log.Message__c, 'Log message do not match.'); 
            System.assertEquals(ex.getStackTraceString(), log.StackTrace__c, 'Log Stack Trace do not match.'); 
        }
    }

    @isTest
    static void testSaveDogNoPermission() { 
        User u = (User)DataCreator.createRecord(User.sObjectType, new Map<SObjectField, Object>
                                                                        {
                                                                            User.ProfileID => queryProfileWithNoCreatePermission()
                                                                        }
        );

        System.runAs(u) {
            try{
                FavoriteDogService.saveDog('Stray', 'Brazillian', 'http://testimg.com');
            } catch(HandledException ex) {
                System.assert(true, 'A HandledException should have been thrown.');
                CalloutErrorLog__c log = [SELECT Id, Message__c, StackTrace__c FROM CalloutErrorLog__c WHERE CreatedById = :UserInfo.getUserId()];
                System.assertNotEquals(null, log, 'A Log should have been generated.');
                System.assertEquals('User ' + u.Id + ' have no access to create a Favorite Dog.', log.Message__c, 'Log message do not match.'); 
                System.assertEquals('FavoriteDogService.saveDog()', log.StackTrace__c, 'Log Stack Trace do not match.'); 
            }
        }
    }

    @isTest
    static void testRemoveDog() {
        FavoriteDog__c fav = (FavoriteDog__c)DataCreator.createRecord(FavoriteDog__c.sObjectType, null);
        FavoriteDogService.removeDog(fav.Id);
        System.assertEquals(new List<FavoriteDog__c>(), [SELECT Id FROM FavoriteDog__c WHERE Id = :fav.Id], 'The favorite dog should have been removed');
    }

    @isTest
    static void testRemoveDogNoId() {

        try {
            FavoriteDogService.removeDog(null);
        } catch (Exception ex) {
            System.assertEquals('System.ListException', ex.getTypeName(), 'A List exception should have been thrown because we are not setting required fields. Instead got ' + ex.getTypeName());
            CalloutErrorLog__c log = [SELECT Id, Message__c, StackTrace__c FROM CalloutErrorLog__c WHERE CreatedById = :UserInfo.getUserId()];
            System.assertNotEquals(null, log, 'A Log should have been generated.'); 
            System.assertEquals(ex.getMessage(), log.Message__c, 'Log message do not match.'); 
            System.assertEquals(ex.getStackTraceString(), log.StackTrace__c, 'Log Stack Trace do not match.'); 
        }
    }

    @isTest
    static void testRemoveDogNoPermission() { 
        User u = (User)DataCreator.createRecord(User.sObjectType, new Map<SObjectField, Object>
                                                                        {
                                                                            User.ProfileID => queryProfileWithNoDeletePermission()
                                                                        }
        );
        FavoriteDog__c fav = (FavoriteDog__c)DataCreator.createRecord(FavoriteDog__c.sObjectType, null);


        System.runAs(u) {
            try{
                FavoriteDogService.removeDog(fav.Id);
            } catch(HandledException ex) {
                System.assert(true, 'A HandledException should have been thrown.');
                CalloutErrorLog__c log = [SELECT Id, Message__c, StackTrace__c FROM CalloutErrorLog__c WHERE CreatedById = :UserInfo.getUserId()];
                System.assertNotEquals(null, log, 'A Log should have been generated.');
                System.assertEquals('User ' + u.Id + ' have no access to delete a Favorite Dog.', log.Message__c, 'Log message do not match.'); 
                System.assertEquals('FavoriteDogService.removeDog()', log.StackTrace__c, 'Log Stack Trace do not match.'); 
            }
        }
    }
}
