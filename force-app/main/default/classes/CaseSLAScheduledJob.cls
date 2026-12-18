public class CaseSLAScheduledJob implements Schedulable {

    public void execute(SchedulableContext context) {

        List<Case> breachedCases = [
            SELECT Id, Status, Escalation_Status__c,
                   Escalation_Level__c, Escalation_Reason__c
            FROM Case
            WHERE Status != 'Resolved'
            AND First_Response_SLA_Status__c = 'Breached'
            AND Escalation_Status__c != 'Escalated'
            LIMIT 200
        ];

        if (!breachedCases.isEmpty()) {

            Set<Id> caseIds = new Set<Id>();

            for (Case c : breachedCases) {
                caseIds.add(c.Id);
            }

            System.enqueueJob(
                new CaseEscalationQueueable(caseIds)
            );
        }
    }
}