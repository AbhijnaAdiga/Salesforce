import { LightningElement } from 'lwc';

export default class LightningRecordPicker extends LightningElement {
    displayInfo = {
        additionalFields: ['Student_Email__c', 'DateOfBirth__c', 'Age__c']
    };
}