@RestResource(urlMapping='/RESTServiceAPI/*')  //Inbound Integration
global with sharing class RESTApexClass {
@httpPost
    global static void Opportunityrec(){
        RestRequest req=RestContext.request;
        try{
            string body = req.requestBody.toString();
            Map<String,object> data = (Map<String,object>)JSON.deserializeUntyped(body);
            string Name =(String)data.get('Name');
            Date Closed_Date =Date.valueOf((String)data.get('Closed Date'));
            Integer Revenue =(Integer)data.get('Revenue');
            Date last30Days = Date.today().addDays(-30);
            if(!(String.isBlank(Name)) && (Closed_Date != null) && (Revenue != null)){
            if(Closed_Date > last30Days && Revenue < 5000){
               Opportunity opp = new Opportunity();
                opp.Name=Name;
                opp.StageName='Perception Analysis';
                opp.CloseDate=Date.today().addDays(+10);
                insert opp;
                String oppId = opp.Id;
                RestContext.response.StatusCode=200;
                RestContext.response.responseBody =Blob.valueOf('Opportunity Created Successfully !!!'+ oppId);
            }else{
                RestContext.response.StatusCode=400;
            }
            }else{
                RestContext.response.StatusCode=400;
            }
               }catch(exception e){
                   RestContext.response.StatusCode=400;
                   throw e;
               }
}
}