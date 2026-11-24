import { LightningElement } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';
import Contact_RECORD from '@salesforce/schema/Contact';
import First_name from '@salesforce/schema/Contact.FirstName';
import Last_name from '@salesforce/schema/Contact.LastName';
import Phone from '@salesforce/schema/Contact.Phone';
import Email from '@salesforce/schema/Contact.Email';
import AccountId from '@salesforce/schema/Contact.AccountId';
export default class CustomRecordForm extends LightningElement {
    fields = {};
    handleFirstNameChange(event) {
        this.fields[First_name.fieldApiName] = event.target.value;
    }
    handleLastNameChange(event) {
        this.fields[Last_name.fieldApiName] = event.target.value;
    }
    handlePhoneChange(event) {
        this.fields[Phone.fieldApiName] = event.target.value;
    }
    handleEmailChange(event) {
        this.fields[Email.fieldApiName] = event.target.value;
    }
    handleAccountIdChange(event) {
        this.fields[AccountId.fieldApiName] = event.target.value;
    }
    handleSave() {
        const recordInput = {
            apiName: Contact_RECORD.objectApiName,
            fields: this.fields
        }
        console.log('recordInput', JSON.stringify(recordInput));
        createRecord(recordInput)
            .then(result => {
                console.log('Contact Inserted', result);
                console.log('Contact Created', result.id);

                this.template.querySelectorAll('lightning-input').forEach(field => {
                    field.value = '';
                });
            })
            .catch(error => {
                console.error('Error Occured', error);
                console.log('Message:', error.body.message);
                console.log('Errors:', error.body.output.errors);
                console.log('Field Errors:', error.body.output.fieldErrors);
            })
    }
}