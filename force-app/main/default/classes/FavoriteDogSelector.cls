public with sharing class FavoriteDogSelector {

    public static List<FavoriteDog__c> selectByUserId() {
        return [SELECT Id, Breed__c, SubBreed__c, PhotoURL__c FROM FavoriteDog__c WHERE OwnerId = :UserInfo.getUserId()];
    }
    
}
