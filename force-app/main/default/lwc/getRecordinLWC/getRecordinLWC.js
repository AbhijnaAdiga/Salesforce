import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';
import CASE_NUM from '@salesforce/schema/Case.CaseNumber';
import CASE_ORIGIN from '@salesforce/schema/Case.Origin';
import CASE_TYPE from '@salesforce/schema/Case.Type';
export default class GetRecordinLWC extends LightningElement {
    @api recordId;
    fields = [CASE_NUM, CASE_ORIGIN, CASE_TYPE];

    @wire(getRecord, { recordId: '$recordId', fields: '$fields' }) caseRecords;

    get casenumber() {
        return getFieldValue(this.caseRecords.data, CASE_NUM);
    }
    get caseorigin() {
        return getFieldValue(this.caseRecords.data, CASE_ORIGIN);
    }
    get casetype() {
        return getFieldValue(this.caseRecords.data, CASE_TYPE);
    }
}