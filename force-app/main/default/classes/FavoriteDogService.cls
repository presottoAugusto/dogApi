public with sharing class FavoriteDogService {
    
    public static void saveDog(String breed, String subBreed, String photoURL) {
        try {
            if (SchemaUtils.getSObjectDescribe('FavoriteDog__c').isCreateable() &&
                SchemaUtils.isCreateable(FavoriteDog__c.Breed__c) &&
                SchemaUtils.isCreateable(FavoriteDog__c.SubBreed__c) &&
                SchemaUtils.isCreateable(FavoriteDog__c.PhotoURL__c)) {
                DataCreator.createRecord(FavoriteDog__c.sObjectType, new Map<SObjectField, Object>{ 
                                                                                FavoriteDog__c.Breed__c => breed, 
                                                                                FavoriteDog__c.SubBreed__c => subBreed, 
                                                                                FavoriteDog__c.PhotoURL__c => photoURL});
            } else {
                throw new HandledException();
            }
        } catch (HandledException hEx) {
            CalloutErrorLogService.log('User ' + UserInfo.getUserId() + ' have no access to create a Favorite Dog.', 'FavoriteDogService.saveDog()', System.now());
            throw hEx;
        } catch (Exception e) {
            CalloutErrorLogService.log(e.getMessage(), e.getStackTraceString(), System.now());
            throw e;
        }
    }

    public static void removeDog(Id dogId) {
        try {
            if (SchemaUtils.getSObjectDescribe('FavoriteDog__c').isDeletable()) {
                FavoriteDog__c dog = new FavoriteDog__c(Id = dogId);
                delete dog; 
            } else {
                throw new HandledException();
            }
        } catch (HandledException hEx) {
            CalloutErrorLogService.log('User ' + UserInfo.getUserId() + ' have no access to delete a Favorite Dog.', 'FavoriteDogService.removeDog()', System.now());
            throw hEx;
        } catch (Exception ex) {
            CalloutErrorLogService.log(ex.getMessage(), ex.getStackTraceString(), System.now());
            throw ex;
        }
    }
}
