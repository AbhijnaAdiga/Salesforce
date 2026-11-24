public with sharing class PrintPDFfromVF {

    public Opportunity opp { get; set; }

    public PrintPDFfromVF(ApexPages.StandardController sc) {
        opp = (Opportunity)sc.getRecord();

        opp = [
            SELECT Name, Amount, StageName,CloseDate
            FROM Opportunity
            WHERE Id = :opp.Id
        ];
    }
}