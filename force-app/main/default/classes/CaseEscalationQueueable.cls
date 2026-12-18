public class CaseEscalationQueueable implements Queueable {

    private Set<Id> caseIds;

    public CaseEscalationQueueable(Set<Id> caseIds) {
        this.caseIds = caseIds;
    }

    public void execute(QueueableContext context) {

        List<Case> casesToUpdate = [
            SELECT Id, Status, Escalation_Status__c,
                   Escalation_Level__c, Escalation_Reason__c
            FROM Case
            WHERE Id IN :caseIds
        ];

        for (Case c : casesToUpdate) {

            if (c.Status != 'Resolved'
                && c.Escalation_Status__c != 'Escalated') {

                c.Status = 'Escalated';
                c.Escalation_Status__c = 'Escalated';
                c.Escalation_Level__c = 'Level 1';

                if (String.isBlank(c.Escalation_Reason__c)) {
                    c.Escalation_Reason__c = 'Management Review';
                }
            }
        }

        if (!casesToUpdate.isEmpty()) {
            update casesToUpdate;
        }
    }
}