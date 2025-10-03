public class DogAPIService {

    public class DogAPIServiceException extends Exception {}

    private static final String CALLOUT_BASE_ENDPOINT = 'callout:DogAPI/{0}';
    private static final String EXCEPTION_CONNECTION = 'We had a problem setting up the connection with the Dog API.';

    public enum RequestType {
        GET_BREED_LIST, GET_SUB_BREED_LIST, BY_BREED, BY_SUB_BREED    
    }
    
    private static String getEndPointSuffix(RequestType type, String breed, String subBreed) {
        switch on type {
            when GET_BREED_LIST {
                return Label.DogAPI_GetBreedList;
            }
            when BY_BREED {
                return String.format(Label.DogAPI_ByBreed, new String[] { breed });
            }
            when GET_SUB_BREED_LIST {
                return String.format(Label.DogAPI_GetSubBreedList, new String[] { breed });
            }
            when BY_SUB_BREED {
                return String.format(Label.DogAPI_BySubBreed, new String[] { breed, subBreed });
            }
            when else {
                throw new DogAPIServiceException(EXCEPTION_CONNECTION) ;
            }
        }
    }

    private static RequestType resolveRequestType(String breed, String subBreed) {
        if (!String.isEmpty(breed) && String.isEmpty(subBreed)) {
            return RequestType.BY_BREED;
        } else if (!String.isEmpty(breed) && !String.isEmpty(subBreed)) {
            return RequestType.BY_SUB_BREED;
        } else {
            throw new DogAPIServiceException(EXCEPTION_CONNECTION);
        }
    }

    public static Object fetchAll() { 
        return doCallout(RequestType.GET_BREED_LIST, null, null);
    }

    public static Object doCallout(RequestType type, String breed, String subBreed) {
        
        Object parsedResponse;
        
        try {
            if (type == null) {
                type = resolveRequestType(breed, subBreed);
            }

            String endpoint = String.format(CALLOUT_BASE_ENDPOINT, new String[] { getEndPointSuffix(type, breed, subBreed) });
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            HttpResponse res = new Http().send(req);
            parsedResponse = parseResponse(type, res);
            
        } catch (CalloutException calloutEx) {
            throw new DogAPIServiceException('We had a problem communicating with the Dog API.');
        } catch (JSONException jEx) {
            throw new DogAPIServiceException('We had a problem understanding the Dog API.');
        } catch(DogAPIServiceException dogEx) {
            throw dogEx;
        } catch (Exception ex) {
            throw new DogAPIServiceException('Oh no! We had an unexpected problem.');
        }

        return parsedResponse;
    }

    private static Object parseResponse(RequestType type, HttpResponse response) {
        if (response.getStatusCode() != 200) {
            return (ResponseErrorWrapper)JSON.deserialize(response.getBody(), ResponseErrorWrapper.class);
        }

        switch on type {
            when GET_BREED_LIST {
                return (ResponseGetAllWrapper)JSON.deserialize(response.getBody(), ResponseGetAllWrapper.class);
            }
            when BY_BREED, GET_SUB_BREED_LIST, BY_SUB_BREED {
                return (ResponseWrapper)JSON.deserialize(response.getBody(), ResponseWrapper.class);
            }
            when else {
                return '';
            }
        }
    }
    
    public class ResponseGetAllWrapper {
        @AuraEnabled
        public Map<String, String[]> message { get; private set; } 
        @AuraEnabled
        public String status { get; private set; }
    }
    
    public class ResponseErrorWrapper {
        @AuraEnabled
        public String message { get; private set; } 
        @AuraEnabled
        public String status { get; private set; }
        @AuraEnabled
        public String code { get; private set; }
    }

    public class ResponseWrapper {
        @AuraEnabled
        public List<String> message { get; private set; } 
        @AuraEnabled
        public String status { get; private set; }
    }
}