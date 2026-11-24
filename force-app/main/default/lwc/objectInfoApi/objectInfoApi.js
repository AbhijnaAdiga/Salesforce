import { LightningElement, api, wire } from 'lwc';
import { getObjectInfo } from "lightning/uiObjectInfoApi";
import Account_OBJECT from "@salesforce/schema/Account";
export default class ObjectInfoApi extends LightningElement {
    objectinfo;
    @wire(getObjectInfo, { objectApiName: Account_OBJECT })
    accountobj({ data, error }) {
        if (data) {
            console.log('JSON Data', JSON.stringify(data));
            this.objectinfo = data;
        } else if (error) {
            console.error('Something went wrong');
        }
    }
}