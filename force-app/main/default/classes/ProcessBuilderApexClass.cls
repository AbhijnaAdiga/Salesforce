public class ProcessBuilderApexClass {
@InvocableMethod
    public static void UpdateCasefromAccount(List<Account> acc){
        Set<Id> accIds = new Set<Id>();
        for(Account acclst:acc){
            accIds.add(acclst.Id);
        }
        List<Case> caselst=[Select Id,Description,AccountId FROM Case where AccountId IN:accIds];
        for(Case cslist:caselst){
            cslist.Description='Updated from Process Builder';
        }
        update caselst;
    }
}