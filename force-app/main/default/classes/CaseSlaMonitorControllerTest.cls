@isTest
private class CaseSlaMonitorControllerTest {

    @isTest
    static void testGetCases() {

        Case testCase = new Case(
            Subject = 'Test SLA Monitoring Case',
            Status = 'New',
            Origin = 'Phone',
            Priority = 'High',
            Support_Category__c = 'Technical Issue'
        );

        insert testCase;

        Test.startTest();
        List<Case> results =
            CaseSlaMonitorController.getCases();
        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals(testCase.Id, results[0].Id);
        System.assertEquals(
            'Test SLA Monitoring Case',
            results[0].Subject
        );
    }
}