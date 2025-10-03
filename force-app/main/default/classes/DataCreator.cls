
public class DataCreator {
    
    private static final Map<SObjectType, System.Type> OBJECT_TO_FACTORY = new Map<SObjectType, System.Type> {
        FavoriteDog__c.sObjectType => FavoriteDogFactory.class,
        User.sObjectType => UserFactory.class
    };

    public static SObject createRecord(SObjectType objectTypeToCreate, Map<Schema.SObjectField , Object> fields) {
        DataFactory factory = (DataFactory) OBJECT_TO_FACTORY.get(objectTypeToCreate).newInstance();
        return factory.setObjectInstance(objectTypeToCreate).setDefaultValues().setFields(fields).createRecord();
    }

    public static List<SObject> createRecordList(SObjectType objectTypeToCreate, Map<Schema.SObjectField, Object> fields, Integer numOfRecords) {
        DataFactory factory = (DataFactory) OBJECT_TO_FACTORY.get(objectTypeToCreate).newInstance();
        return factory.setObjectInstance(objectTypeToCreate).setDefaultValues().setFields(fields).createRecords(numOfRecords);
    }
}