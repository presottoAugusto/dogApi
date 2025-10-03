public abstract class DataFactory {

    protected Map<Schema.SObjectField, Object> fields = new Map<Schema.SObjectField, Object>();

    SObject sObjectInstance;

    public abstract DataFactory setDefaultValues();

    public DataFactory setObjectInstance(SObjectType type) {
        this.sObjectInstance = type.newSObject();
        return this;
    }

    public DataFactory setFields(Map<Schema.SObjectField, Object> fields) {
        if ( fields != null ) { this.fields.putAll(fields); }
        return this;
    }

    private Object getFieldValue(Object fieldValue, Integer recordIndex) {
        if(fieldValue instanceof String) {
            return mergeValue((String)fieldValue, recordIndex.format());
        } else {
            return fieldValue;
        } 
    }
    
    private static String mergeValue(String text, String value) {
        if (text == null) { 
            return null;
        }
        String pattern = '(?i)\\{!index\\}';
        return text.replaceAll(pattern, value);
    }

    public SObject getRecord(Integer index) {
        SObject sObj = this.sObjectInstance.clone(false, false, false, false);
        sObj.clear();
        for (Schema.SObjectField field : fields.keySet()) {
            if (fields.get(field) != null) {
                sObj.put(field, getFieldValue(fields.get(field), 0));
            }
        }
        return sObj;
    }
    
    public SObject createRecord() {
        SObject sObj = this.getRecord(0);
        insert sObj;
        return sObj;
    }

    public List<SObject> createRecords(Integer numOfRecords) {
        if (numOfRecords == null) {
            numOfRecords = 0;
        }
        List<SObject> sObjList = new List<SObject>();
        for (Integer i = 0; i < numOfRecords; i++) {
            sObjList.add(this.getRecord(i));
        }
        insert sObjList;
        return sObjList;
    }
}