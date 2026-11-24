public class ApexRestRailwayStatus {
    public static TrainWrapperclass liverailstat(Integer trainnum){
        Httprequest req = new HttpRequest();
        req.setEndpoint('callout:RailStatus?train_no='+EncodingUtil.urlEncode(String.valueOf(trainnum), 'UTF-8'));
        req.setMethod('GET');
        Http http = new Http();
        Httpresponse res = http.send(req);
        TrainWrapperclass trainwrp = new TrainWrapperclass();
        if(res.getStatusCode()==200){
            System.debug(res.getStatusCode());
            System.debug(res.getBody());
            trainwrp = (TrainWrapperclass)JSON.deserialize(res.getBody(),TrainWrapperclass.class);
            System.debug(trainwrp);
        }
        return trainwrp;
    }
    public class TrainWrapperclass{
        public string train_name;
        public string message;
        public string updated_time;
    }
}