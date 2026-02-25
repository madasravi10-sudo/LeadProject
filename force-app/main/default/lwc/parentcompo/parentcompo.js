import { LightningElement } from 'lwc';

export default class Parentcompo extends LightningElement {
    parentmessage = 'hello child';

    sendtochild() {
        const child = this.template.querySelector('c-child-compo');
        if (child) {
            child.showalert();
        }
    }
}