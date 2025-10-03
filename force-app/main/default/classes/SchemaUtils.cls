public with sharing class SchemaUtils {
	public class InvalidSObjectTypeException extends Exception {}

	public static Map<String, Schema.SObjectType> globalDescribe {
		get {
			if(globalDescribe == null) {
				globalDescribe = Schema.getGlobalDescribe();
            }

			return globalDescribe;
		}
        private set;
	}

	public static Schema.DescribeSObjectResult getSObjectDescribe(String sObjectName) {
		Schema.SObjectType sObjectType = globalDescribe.get(sObjectName);

		if (sObjectType == null) {
            throw new InvalidSObjectTypeException('The name \'' + sObjectName + '\' is not a valid SObject name.');   
        }

		return sObjectType.getDescribe();
	}

    public static Boolean isCreateable(Schema.SObjectField field) {
        return field.getDescribe().isCreateable();
    }
}