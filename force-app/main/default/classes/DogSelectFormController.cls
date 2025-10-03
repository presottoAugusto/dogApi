public with sharing class DogSelectFormController {
    
    @AuraEnabled
    public static Object fetchAllBreeds() {
        try {
            return DogAPIService.fetchAll();
        } catch (Exception ex) {
            throw new AuraHandledException(ex.getMessage());
        }
    }

    @AuraEnabled
    public static Object fetchImages(String breed, String subBreed) {
        try {
            return DogAPIService.doCallout(null, breed, subBreed);
        } catch (Exception ex) {
            throw new AuraHandledException(ex.getMessage());
        }
    }
}
