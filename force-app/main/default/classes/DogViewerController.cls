public with sharing class DogViewerController {
    
    @AuraEnabled(Cacheable=true)
    public static List<FavoriteDog__c> getFavorites() {
        try {
            return FavoriteDogSelector.selectByUserId();
        } catch (Exception ex) {
            throw new AuraHandledException(ex.getMessage());
        }
    }

    @AuraEnabled
    public static void saveAsFavorite(String breed, String subBreed, String photoURL) {
        try {
            FavoriteDogService.saveDog(breed, subBreed, photoURL);
        } catch (Exception ex) { 
            throw new AuraHandledException('We had a problem favoriting this cute dog.');
        }
    }

    @AuraEnabled
    public static void removeFavorite(Id dogId) {
        try {
            FavoriteDogService.removeDog(dogId);
        } catch (Exception ex) {
            // throw new AuraHandledException('We had a problem unfavoriting this cute dog.');
            throw new AuraHandledException(ex.getMessage());
        }
    }
}