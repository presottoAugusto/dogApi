public class UserFactory extends DataFactory {
    
    @TestVisible
    private Id getDefaultProfileId() {
        return [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id;
    }

    public override DataFactory setDefaultValues() {
        if (Test.isRunningTest()) {
            this.setFields(new Map<Schema.SObjectField, Object>{ 
                User.LastName             => 'Test User',
                User.Email                => 'test@test.com',
                User.Alias                => 'tUser',
                User.Username             => 'testDogLover@test.com',
                User.LocaleSidKey         => 'en_US',
                User.TimeZoneSidKey       => 'GMT',
                User.ProfileID            => getDefaultProfileId(),
                User.LanguageLocaleKey    => 'en_US',
                User.EmailEncodingKey     => 'UTF-8'
            });
        }
        return this;
    }
 
}
