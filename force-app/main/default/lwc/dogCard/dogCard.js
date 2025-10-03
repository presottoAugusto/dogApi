import { LightningElement, api } from 'lwc';
export default class DogCard extends LightningElement {
    @api imgPath;
    @api breed;
    @api favorite;
    
    isLoading = true;

    get imgClass() {
        return this.isLoading ? 'slds-hide' : '';
    }

    get avatarClass() {
        return this.isLoading? 'avatar white-bg' : 'avatar';
    }

    get isFavorite() {
        return this.favorite;
    }

    imageLoaded() {
        this.isLoading = false;
    }
}