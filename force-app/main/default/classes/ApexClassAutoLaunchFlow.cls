public class ApexClassAutoLaunchFlow {
    public static void CallingAutoLaunchFlow(){ 
        Map<String,Object> params = new Map<String,Object>();
        params.put('recordId','006gL00000A0eODQAZ');
        Flow.interview.Opportunity_Get_Record Autoflow = new Flow.interview.Opportunity_Get_Record(params);
        Autoflow.start();
        String output=(String) Autoflow.getVariableValue('OppStatus');
        String outputval=(String) Autoflow.getVariableValue('OppAmount');
        String outputvalue=(String) Autoflow.getVariableValue('ClosedDate');
        System.debug(output+' '+outputval+' '+outputvalue);
    }
}