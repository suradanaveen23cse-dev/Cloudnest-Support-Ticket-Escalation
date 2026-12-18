@isTest
private class CaseEscalationQueueableTest {

    @isTest
    static void testQueueableEscalatesCase() {

        Case c = new Case(
            Subject = 'Queueable Escalation Test',
            Status = 'Working',
            Origin = 'Phone',
            Priority = 'High',
            Description = 'Testing asynchronous escalation',
            Support_Category__c = 'Technical Issue'
        );

        insert c;

        Test.startTest();

        System.enqueueJob(
            new CaseEscalationQueueable(new Set<Id>{c.Id})
        );

        Test.stopTest();

        Case updatedCase = [
            SELECT Status, Escalation_Status__c,
                   Escalation_Level__c, Escalation_Reason__c
            FROM Case
            WHERE Id = :c.Id
        ];

        System.assertEquals('Escalated', updatedCase.Status);
        System.assertEquals('Escalated', updatedCase.Escalation_Status__c);
        System.assertEquals('Level 1', updatedCase.Escalation_Level__c);
        System.assertEquals(
            'Management Review',
            updatedCase.Escalation_Reason__c
        );
    }

    @isTest
    static void testQueueableDoesNotEscalateResolvedCase() {

        Case c = new Case(
            Subject = 'Resolved Queueable Test',
            Status = 'Resolved',
            Origin = 'Phone',
            Priority = 'High',
            Description = 'Already resolved',
            Support_Category__c = 'Technical Issue'
        );

        insert c;

        Test.startTest();

        System.enqueueJob(
            new CaseEscalationQueueable(new Set<Id>{c.Id})
        );

        Test.stopTest();

        Case updatedCase = [
            SELECT Status, Escalation_Status__c
            FROM Case
            WHERE Id = :c.Id
        ];

        System.assertEquals('Resolved', updatedCase.Status);
    }
}