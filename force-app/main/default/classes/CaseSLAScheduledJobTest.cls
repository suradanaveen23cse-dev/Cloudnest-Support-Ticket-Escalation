@isTest
private class CaseSLAScheduledJobTest {

    @isTest
    static void testScheduledJobExecution() {

        Case c = new Case(
            Subject = 'Scheduled SLA Test',
            Status = 'Working',
            Origin = 'Phone',
            Priority = 'High',
            Description = 'Testing scheduled SLA escalation',
            Support_Category__c = 'Technical Issue',
            First_Response_Due_At__c = System.now().addHours(-2)
        );

        insert c;

        Test.startTest();

        String jobId = System.schedule(
            'Case SLA Scheduled Test',
            '0 0 0 1 1 ? 2099',
            new CaseSLAScheduledJob()
        );

        Test.stopTest();

        System.assertNotEquals(null, jobId);
    }
}