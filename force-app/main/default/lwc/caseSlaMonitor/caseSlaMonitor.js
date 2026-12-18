
import { LightningElement, wire } from 'lwc';
import getCases from '@salesforce/apex/CaseSlaMonitorController.getCases';

const COLUMNS = [
    { label: 'Case Number', fieldName: 'CaseNumber', type: 'text' },
    { label: 'Subject', fieldName: 'Subject', type: 'text' },
    { label: 'Priority', fieldName: 'Priority', type: 'text' },
    { label: 'Status', fieldName: 'Status', type: 'text' },
    {
        label: 'First Response SLA',
        fieldName: 'First_Response_SLA_Status__c',
        type: 'text'
    },
    {
        label: 'Resolution SLA',
        fieldName: 'Resolution_SLA_Status__c',
        type: 'text'
    },
    {
        label: 'Escalation Level',
        fieldName: 'Escalation_Level__c',
        type: 'text'
    }
];

export default class CaseSlaMonitor extends LightningElement {
    columns = COLUMNS;
    cases = [];
    error;
    isLoading = true;

    @wire(getCases)
    wiredCases({ data, error }) {
        this.isLoading = false;

        if (data) {
            this.cases = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.cases = [];
        }
    }

    get hasCases() {
        return this.cases.length > 0;
    }

    get hasError() {
        return !!this.error;
    }
}
