public class ApexRestCalloutNews {
    public static void NewsCallout(String con){
        String apikey = System.label.NewsAPI;
        Httprequest req = new HttpRequest();
        req.setEndpoint('callout:NewsAPI/v2/top-headlines?sources='+EncodingUtil.urlEncode(con, 'UTF-8')+'&apiKey=' +EncodingUtil.urlEncode(apikey, 'UTF-8'));
        req.setMethod('GET');
        Map<String,Object> jsondata = new Map<String,Object>();
        Http http = new Http();
        try{
            Httpresponse res = http.send(req);
            if(res.getStatusCode() == 200){
                System.debug(JSON.serialize(res.getBody())); 
                jsondata=(Map<String,Object>)JSON.deserializeUntyped(res.getBody());
                System.debug(jsondata);
            }
        }catch(exception e){
            throw e;
        }
    }
}