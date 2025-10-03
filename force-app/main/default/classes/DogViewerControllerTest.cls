@isTest
public class DogViewerControllerTest {
    
    @isTest
    static void testGetFavorites() {
        FavoriteDog__c fav = (FavoriteDog__c)DataCreator.createRecord(FavoriteDog__c.sObjectType, null);

        List<FavoriteDog__c> createdFavorite = DogViewerController.getFavorites();
        System.assert(!createdFavorite.isEmpty(), 'A favorite dog should have been returned');
    }

    @isTest
    static void testSaveAsFavorite() {
        DogViewerController.saveAsFavorite('Stray', 'Brazillian', 'http://imgTest.com');

        List<FavoriteDog__c> createdFavorite = [SELECT Id, Breed__c, SubBreed__c, PhotoURL__c FROM FavoriteDog__c];
        System.assert(!createdFavorite.isEmpty(), 'A favorite dog should have been returned');
        System.assertEquals('Stray', createdFavorite.get(0).Breed__c, 'A favorite dog should have been returned');
        System.assertEquals('Brazillian', createdFavorite.get(0).SubBreed__c, 'A favorite dog should have been returned');
        System.assertEquals('http://imgTest.com', createdFavorite.get(0).PhotoURL__c, 'A favorite dog should have been returned');

    }
    
    @isTest
    static void testRemoveFavorite() {
        FavoriteDog__c fav = (FavoriteDog__c)DataCreator.createRecord(FavoriteDog__c.sObjectType, null);
        DogViewerController.removeFavorite(fav.Id);
        System.assertEquals(new List<FavoriteDog__c>(), [SELECT Id FROM FavoriteDog__c WHERE Id = :fav.Id], 'The favorite dog should have been removed');

    }
}   
