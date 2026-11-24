Public class AccConRelQueuableApexClass implements queueable{
Public list<Account> acclst;
    Public AccConRelQueuableApexClass(List<Account> acclist){
        this.acclst=acclist;
    }
    Public void execute(QueueableContext QC){
        List<AccountContactRelation> accConlst = new List<AccountContactRelation>();
        for(Account acCon:acclst){
            AccountContactRelation accConRel = new AccountContactRelation();
            accConRel.AccountId=acCon.Id;
            accConRel.ContactId='003gL000008NlLGQA0';
            accConRel.IsActive=true;
            accConRel.StartDate=Date.today();
            accConlst.add(accConRel);
        }
        System.debug(accConlst);
        insert accConlst;
    }
}