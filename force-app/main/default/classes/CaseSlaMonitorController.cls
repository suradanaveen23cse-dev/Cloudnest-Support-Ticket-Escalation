public with sharing class CaseSlaMonitorController {

    @AuraEnabled(cacheable=true)
    public static List<Case> getCases() {
        return [
            SELECT Id,
                   CaseNumber,
                   Subject,
                   Priority,
                   Status,
                   First_Response_SLA_Status__c,
                   Resolution_SLA_Status__c,
                   Escalation_Level__c,
                   Escalation_Status__c
            FROM Case
            ORDER BY CreatedDate DESC
            LIMIT 50
        ];
    }
}