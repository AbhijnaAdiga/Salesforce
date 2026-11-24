@RestResource(urlMapping='/AccountServiceAPI/*')  //Inbound Integration
global with sharing class AccountRestApexClass {
    global class wrapperclass{
        public string name;
        public integer concontact;
        public string errormsg;
    }
    global class Accountcreatewrapper{
        public string accountId;
        public string msg;
    }
     /*global class leadupdatewrapper{
        public string msg;
    }
    @httpGet
    global static wrapperclass AccountSummary(){
        wrapperclass res= new wrapperclass();
        try{
            RestRequest req=RestContext.request;
            System.debug(req.requestURI);
            System.debug(req);
            String accId=req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
            Account acc=[SELECT Id,Name,(Select Id from Contacts)FROM Account WHERE Id =:accId];
            res.name=acc.Name;
            res.concontact=acc.Contacts.size();
            System.debug(res);
        }catch(queryException e){
            res.errormsg='Something went wrong!!!';
            RestContext.response.StatusCode=400;
        }
        return res;
    }*/
   @httpPost
    global static Accountcreatewrapper accountcreation(){
        RestRequest req=RestContext.request;
         Accountcreatewrapper res =  new Accountcreatewrapper();
        try{
             Accountcreatewrapper response =  new Accountcreatewrapper();
            string body = req.requestBody.toString();
            Map<String,object> data = (Map<String,object>)JSON.deserializeUntyped(body);
            string Name =(String)data.get('Name');
            string industry =(String)data.get('Industry');
            string Phone =(String)data.get('Phone');
            if(String.isBlank(Name) && String.isBlank(industry)){
               RestContext.response.StatusCode=400;
                response.msg='Please Enter Mandatory Fields!!!';
            }
            Account acc= new Account();
            acc.Name=Name;
            acc.Industry=industry;
            acc.Phone=Phone;
            insert acc;
            res.accountId = acc.Id;
            res.msg='Account Created Successfully with accountID:'+acc.Id;
            RestContext.response.StatusCode=200;
        }catch(queryException e){
             Accountcreatewrapper resp =  new Accountcreatewrapper();
            resp.msg='Something went wrong!!!';
            RestContext.response.StatusCode=400;
        }
        return res;
    }
 /*@httpPost
    global static leadupdatewrapper LeadUpdate(){
        RestRequest req=RestContext.request;
        List<Lead> lst=new List<Lead>();
        leadupdatewrapper response =  new leadupdatewrapper();
        try{
            string body = req.requestBody.toString();
            Map<String,object> data = (Map<String,object>)JSON.deserializeUntyped(body);
            string Name =(String)data.get('Name');
           List<Lead> leadlst =[Select Name,LeadSource FROM Lead where Name =:Name];
            if(!String.isBlank(Name) && !leadlst.isEmpty()){
                for(Lead ls:leadlst){
                ls.LeadSource='Phone Inquiry';
                lst.add(ls);
                }
            update lst;
            response.msg = 'Lead Updated Successfully!!';
            RestContext.response.StatusCode=200;
            }else{
                response.msg = 'Something went wrong!!!'; 
                RestContext.response.StatusCode=400;
            }
    }catch(queryException e){
		    response.msg = 'Something went wrong!!!'; 
        RestContext.response.StatusCode=400;
    }
        return response;
    }*/
}