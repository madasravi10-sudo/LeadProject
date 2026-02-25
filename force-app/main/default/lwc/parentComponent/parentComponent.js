import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {
    inputvalue='';
    handleInputChange(event){
        this.inputvalue = event.target.value;
    }
}