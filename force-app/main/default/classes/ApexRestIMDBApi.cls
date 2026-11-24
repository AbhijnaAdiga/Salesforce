public class ApexRestIMDBApi {
    public static void IMDBApiCallout(String moviename){
        String i = 'tt3896198';
        String appid = '8279bea7';
        Httprequest req = new HttpRequest();
        req.setEndpoint('callout:IMDB_Api?i='+EncodingUtil.urlEncode(i, 'UTF-8')+'&apikey=' +EncodingUtil.urlEncode(appid, 'UTF-8') +'&t='+EncodingUtil.urlEncode(moviename, 'UTF-8'));
        req.setMethod('GET');
        Http http = new Http();
        Httpresponse res = http.send(req);
        System.debug(res.getStatusCode());
        System.debug(res.getBody());
        System.debug(JSON.serializePretty(res.getBody()));
    }
}