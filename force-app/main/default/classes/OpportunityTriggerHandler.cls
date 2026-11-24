public class OpportunityTriggerHandler {
    public static void handleAfterUpdate(List<Opportunity> newRec){
        String Status = 'Not Started';
        String Subject ='Split Revenue';
        List<Task> taslistInsert = new List<Task>();
        for(Opportunity OppRec : newRec){
            if(OppRec.StageName == 'Closed Won'){
                Task taskRec = new Task();
                taskRec.Priority='High';
                taskRec.OwnerId=OppRec.OwnerId;
                taskRec.Description='Please Split Revenue';
                taskRec.Status = Status;
                taskRec.Subject = Subject;
                taskRec.WhatId = OppRec.Id;
                taslistInsert.add(taskRec);
            }
        }
        if(!taslistInsert.isEmpty()){
            insert taslistInsert;
        }
    }
    public static void UpdateContactTitle(List<Opportunity> newRec){
       List<Account> conlst = new List<Account>();
        for(Opportunity opp : newRec){
            Account acc = new Account();
            acc.Id=opp.AccountId;
            acc.Site=opp.StageName;
            conlst.add(acc);
        }
        update conlst;
    }
    public static void handlebeforeInsert(List<Opportunity> newRec){
        Set<Id> AccountIdset = new Set<Id>();
        for(Opportunity opp : newRec){
            if(opp.AccountId != null){
                AccountIdset.add(opp.AccountId);
            }
        }
        Map<Id,Account> AccountMap = new Map<Id,Account>([Select Id,Description,Name,OwnerId FROM Account Where Id IN : AccountIdset]);
        
        for (Opportunity opprec : newRec){
            Account acc = AccountMap.get(opprec.AccountId);
            opprec.Description = acc.Description;
            opprec.Name = acc.Name;
            opprec.OwnerId = acc.OwnerId;
        }
    }
    public static void UpdateDesc(List<Opportunity> newRec){
        for(Opportunity opp:newRec){
            if(opp.Amount != null && opp.Amount >= 10000 && opp.Amount <= 50000){
                opp.Description='Hot Opportunity';
            }
        }
    }
    public static void AmountValidation(List<Opportunity> newRec){
        for(Opportunity opp:newRec){
            if(opp.Amount == null ){
                opp.addError('Please Enter Amount!');
            }
        }
    }
    public static void AmountValidation(List<Opportunity> newRec,Map<Id,Opportunity> oldMap){
        Set<Id> accId = new Set<Id>();
        for(Opportunity oppList:newRec){
            if(oldMap.get(oppList.Id).StageName != oppList.StageName){
                accId.add(oppList.AccountId);
            }
        }
        Map<Id,Opportunity> OppMap = new Map<Id,Opportunity>();
        List<Opportunity> Opplist = [Select Id,AccountId,StageName FROM Opportunity where AccountId IN:accId];
        for(Opportunity opp:Opplist){
            
        }
    }
    public static void NotifyUser(List<Opportunity> newRec,Map<Id,Opportunity> oldMap){
        CustomNotificationType notifType = [SELECT Id FROM CustomNotificationType WHERE DeveloperName = 'Opportunity_Stage'];
        for(Opportunity oppList:newRec){
            if(oldMap.get(oppList.Id).StageName != oppList.StageName){
                Messaging.CustomNotification notification = new Messaging.CustomNotification();
                notification.setTitle('Opportunity Stage Changed');
                notification.setBody('Opportunity stage has been updated.');
                notification.setTargetId(oppList.Id);
                notification.setNotificationTypeId(notifType.Id);
                Set<String> recipients = new Set<String>();
                recipients.add(oppList.OwnerId);
                notification.send(recipients);
            }
    }
}
    public static void SumOfAllOpportunity(List<Opportunity> newRec){
        Set<Id> accId=new Set<Id>();
        for(Opportunity opplist:newRec){
            accId.add(opplist.AccountId);
        }
    }
    public static void UpdateAccDesc(List<Opportunity> newRec,Map<Id,Opportunity> oldMap){
        Set<Id> accId=new Set<Id>(); 
        for(Opportunity opplist:newRec){
            accId.add(opplist.AccountId);
        }
        List<Opportunity> opps = [Select Id,AccountId,Name,Amount FROM Opportunity where AccountId IN:accId AND Amount != null];
        Set<Id> accIds=new Set<Id>(); 
        for(Opportunity opp:opps){
            accIds.add(opp.AccountId);
        }
        AggregateResult results = [SELECT MAX(Amount) maxAmount FROM Opportunity WHERE AccountId IN:accIds];
        Decimal maxAmounts = (Decimal) results.get('maxAmount');
        for(Id ids:accIds){
            Account acc = new Account();
            acc.Id = ids;
            acc.Description= 'Opportunity with highest Amount'+maxAmounts;
        }
    }
    public static void SumofAllOppsonAcc(List<Opportunity> newRec){
         Set<Id> accId=new Set<Id>(); 
        for(Opportunity opplist:newRec){
            accId.add(opplist.AccountId);
        }
         AggregateResult results = [SELECT SUM(Amount) sumamt FROM Opportunity WHERE AccountId IN:accId AND Amount != null];
        Decimal totalsum = (Decimal) results.get('sumamt');
        List<Account> acclst = new List<Account>();
        for(Id ids:accId){
            Account acc = new Account();
            acc.Id = ids;
            acc.Sum_of_Opportunity_Amount__c=totalsum;
            acclst.add(acc);
        }
        update acclst;
    }
    public static void SendEmailtoOwner(List<Opportunity> newRec){
        Set<Id> ownerId=new Set<Id>(); 
        for(Opportunity opplist:newRec){
 			if(opplist.Amount > 10000){
            ownerId.add(opplist.OwnerId);
            }
        }
        			List<User> uslst = [Select Id,Name,Email FROM User where Id IN:ownerId];
        			List<String> emails = new List<String>();
        			for (User u : uslst) {
    				emails.add(u.Email);
					}
        			List<Messaging.SingleEmailMessage> message = new List<Messaging.SingleEmailMessage>();
                    Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                    mail.setToAddresses(emails);
   				 	mail.Subject='Opportunity created with Amount More than 10000';
                    mail.plaintextbody='Opportunity created or Updated with Amount More than 10000';
                    message.add(mail);
        System.debug(emails);
    }
    public static void OpportunityDescUpd(List<Opportunity> newRec){
        Set<Id> accId = new Set<Id>();
        for(Opportunity opps:newRec){
            accId.add(opps.AccountId);
        }
        List<Account> acc =[Select Id,Description FROM Account where Id IN:accId];
        Map<Id,String> accMap=new Map<Id,String>();
        for(Account accs:acc){
            accMap.put(accs.Id,accs.Description);
        }
        for(Opportunity opplst:newRec){
            opplst.Description=accMap.containsKey(opplst.AccountId) ? accMap.get(opplst.AccountId) : '';
        }
    }
    public static void MaxOpportunityAmount(List<Opportunity> newRec){
        Set<Id> accId = new Set<Id>();
        for(Opportunity opps:newRec){
            accId.add(opps.AccountId);
        }
        System.debug(accId);
        AggregateResult[] result = [SELECT MAX(Amount) maxAmount FROM Opportunity where AccountId IN:accId]; 
		Decimal maxoppamt = (Decimal) result[0].get('maxAmount'); 
        System.debug(maxoppamt);
        List<Account> acclst=new List<Account>();
        for(Account acc:[SELECT Id,MaxOpportunityAmount__c FROM Account where Id IN:accId]){
            acc.MaxOpportunityAmount__c=maxoppamt;
            acclst.add(acc);
            System.debug(acclst);
        }
        update acclst;
    }
}