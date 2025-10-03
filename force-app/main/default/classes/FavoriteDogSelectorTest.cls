@isTest
public class FavoriteDogSelectorTest {
    
    @isTest
    static void testSelectById() {
        FavoriteDog__c fav = (FavoriteDog__c)DataCreator.createRecord(FavoriteDog__c.sObjectType, null);

        List<FavoriteDog__c> createdFavorite = FavoriteDogSelector.selectByUserId();
        System.assert(!createdFavorite.isEmpty(), 'A favorite dog should have been returned');
        System.assertEquals(fav.Id, createdFavorite.get(0).Id, 'Favorite Dog Id do not match.');
    }

    @isTest
    static void testSelectByIdNoReturn() {
        List<FavoriteDog__c> createdFavorite = FavoriteDogSelector.selectByUserId();
        System.assert(createdFavorite.isEmpty(), 'A favorite dog should not have been returned');
    }
}
