public class RestCalloutQueuableApex implements queueable,Database.AllowsCallouts{
Public list<Contact> Con; 
    Public RestCalloutQueuableApex(list<Contact> conlist){
        this.Con=conlist;
    }
    Public void execute(queueablecontext QC){
		Httprequest req = new HttpRequest();
        req.setEndpoint('callout:RestPOSTCallouts');
        req.setMethod('GET');
        Http http = new Http();
        Httpresponse res = http.send(req);
        System.debug(res.getStatusCode());
        if(res.getStatusCode()==200){
            System.debug(JSON.serialize(res.getBody()));
        }
    }
}