
public class FavoriteDogFactory extends DataFactory {

    public override DataFactory setDefaultValues() {
        if (Test.isRunningTest()) {
            this.setFields(new Map<SObjectField, Object>{
                FavoriteDog__c.Breed__c => 'Stray',
                FavoriteDog__c.SubBreed__c => 'Brazillian',
                FavoriteDog__c.PhotoURL__c => 'http://imgTest.com'
            });
        }
        return this;
    }
}