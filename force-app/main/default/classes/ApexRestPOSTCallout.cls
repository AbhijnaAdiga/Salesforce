public class ApexRestPOSTCallout {
    public static void PostCallout(){
        String apikey = System.label.NewsAPI;
        Httprequest req = new HttpRequest();
        Map<String, Object> dataMap = new Map<String, Object>();
        dataMap.put('year', 2019);
        dataMap.put('price', 1849.99);
        dataMap.put('CPU model', 'Intel Core i9');
        dataMap.put('Hard disk size', '1 TB');
        Map<String, Object> requestMap = new Map<String, Object>();
        requestMap.put('name', 'Apple MacBook Pro 16');
        requestMap.put('data',dataMap);
        System.debug(requestMap);
        req.setEndpoint('callout:RestPOSTCallouts');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        req.setBody(JSON.serialize(requestMap));
        Http http = new Http();
        Outputwrapper prdwrp = new Outputwrapper();
        try{
            Httpresponse res = http.send(req);
            if(res.getStatusCode() == 200){
                System.debug(JSON.serialize(res.getBody()));
                prdwrp = (Outputwrapper)JSON.deserialize(res.getBody(),Outputwrapper.class);
                System.debug(prdwrp);
            }
        }catch(exception e){
            throw e;
        }
    }
    public class Outputwrapper{
        public String id;
        public string name;
        public String createdAt;
        public ProductData data;
    }
    public class ProductData {
        public Integer year;
        public Decimal price;
        public String cpuModel;
        public String hardDiskSize;
    }
    
}