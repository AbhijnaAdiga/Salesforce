import { LightningElement } from 'lwc';
import getContact from '@salesforce/apex/ContactSearch.getContact'
export default class LightningDataTablewithsearch extends LightningElement {
    searchkey = '';
    contacts = [];
    columns = [
        { label: 'Name', fieldName: 'Name' },
        { label: 'Phone', fieldName: 'Phone', type: 'phone' },
        { label: 'Title', fieldName: 'Title' }
    ];

    handleNameChange(event) {
        this.searchkey = event.target.value;
    }

    handleSearch() {
        getContact({ searchkey: this.searchkey })
            .then(result => {
                this.contacts = result;
                console.log('ContactsList', result);
            })
            .catch(error => {
                console.error(error);
            })
    }
}