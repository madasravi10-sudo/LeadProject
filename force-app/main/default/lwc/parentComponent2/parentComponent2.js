import { LightningElement } from 'lwc';

export default class ParentComponent2 extends LightningElement {
    childData= '';
    sendMessage(){
        this.childData= 'message from parent at' + new Date().toLocaleString();

    }
}