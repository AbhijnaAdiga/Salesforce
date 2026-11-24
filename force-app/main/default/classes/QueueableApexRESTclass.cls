public class QueueableApexRESTclass implements Queueable,Database.AllowsCallouts {
Public string cityname;
    Public QueueableApexRESTclass(String city){
        this.cityname=city;
    }
    Public void execute(queueablecontext QC){
        Id jobId=QC.getJobId();
        System.debug(jobId);
		String appid = System.label.WeatherAPI;
        Httprequest req = new HttpRequest();
        req.setEndpoint('callout:WeatherAPI/data/2.5/weather?q=' +EncodingUtil.urlEncode(cityname, 'UTF-8') +'&APPID=' +EncodingUtil.urlEncode(appid, 'UTF-8'));
        req.setMethod('GET');
        Http http = new Http();
        Httpresponse res = http.send(req);
        System.debug(res.getStatusCode());
        System.debug(JSON.serialize(res.getBody()));
        System.debug(appid+' '+cityname);
    }
}