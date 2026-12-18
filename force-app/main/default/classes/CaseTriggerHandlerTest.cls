@isTest
private class CaseTriggerHandlerTest {

    @isTest
    static void testReopenResolvedCaseWithBlankDescription() {

        Case c = new Case(
            Subject = 'Test Resolved Case',
            Status = 'Resolved',
            Origin = 'Phone',
            Priority = 'High',
            Description = 'Initial description',
            Support_Category__c = 'Technical Issue'
        );
        insert c;

        c.Status = 'Working';
        c.Description = '';

        Test.startTest();
        Database.SaveResult result = Database.update(c, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess());
        System.assert(
            result.getErrors()[0].getMessage().contains(
                'Please provide a description'
            )
        );
    }

    @isTest
    static void testReopenResolvedCaseWithDescription() {

        Case c = new Case(
            Subject = 'Test Resolved Case',
            Status = 'Resolved',
            Origin = 'Phone',
            Priority = 'High',
            Description = 'Initial description',
            Support_Category__c = 'Technical Issue'
        );
        insert c;

        c.Status = 'Working';
        c.Description = 'Additional investigation required';

        Test.startTest();
        update c;
        Test.stopTest();

        Case updatedCase = [
            SELECT Status, Description
            FROM Case
            WHERE Id = :c.Id
        ];

        System.assertEquals('Working', updatedCase.Status);
        System.assertEquals(
            'Additional investigation required',
            updatedCase.Description
        );
    }

    @isTest
    static void testBulkCaseUpdates() {

        List<Case> casesToInsert = new List<Case>();

        for (Integer i = 0; i < 200; i++) {
            casesToInsert.add(new Case(
                Subject = 'Bulk Test Case ' + i,
                Status = 'Resolved',
                Origin = 'Phone',
                Priority = 'High',
                Description = 'Initial description',
                Support_Category__c = 'Technical Issue'
            ));
        }

        insert casesToInsert;

        for (Case c : casesToInsert) {
            c.Status = 'Working';
            c.Description = 'Bulk investigation required';
        }

        Test.startTest();
        update casesToInsert;
        Test.stopTest();

        List<Case> updatedCases = [
            SELECT Id, Status
            FROM Case
            WHERE Id IN :casesToInsert
        ];

        System.assertEquals(200, updatedCases.size());

        for (Case c : updatedCases) {
            System.assertEquals('Working', c.Status);
        }
    }
}