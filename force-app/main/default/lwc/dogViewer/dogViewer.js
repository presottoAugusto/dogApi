import { LightningElement, wire } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import getFavorites from '@salesforce/apex/DogViewerController.getFavorites';
import setFavorite from '@salesforce/apex/DogViewerController.saveAsFavorite';
import removeFavorite from '@salesforce/apex/DogViewerController.removeFavorite';

import { capitalize } from 'c/textUtils';

export default class DogViewer extends LightningElement {

    dogPics = [];
    breed = '';
    subBreed = '';
    favorites = [];

    wiredFavorites;

    processingClick;

    get emptyDogPics() {
        return this.dogPics.length === 0;
    }

    get emptyFavs() {
        return this.favorites.length === 0;
    }

    @wire(getFavorites)
    startFavorites(result) {
        this.wiredFavorites = result;

        if (result.data) {
            this.favorites = result.data;
        }
    }

    handleDogFetch(evt) {
        if (evt.detail) {
            console.log(this.favorites);
            // Need to check if the pic is on favorites
            this.dogPics = evt.detail.pics?.map((item) => {
                                return {
                                    url: item,
                                    isFavorite: this.isFavorite(item)
                                }
                            });
            this.breed = capitalize(evt.detail.breed);
        }
    }

    isFavorite(pic) {
        return Array.isArray(this.favorites) && this.favorites.some((fav) => fav.PhotoURL__c === pic);
    }

    animateOnFavorite(el) {
        el.animate([ { transform: 'scale(1)', boxShadow: '-1px -1px 9px -1px rgb(0 0 0 / 28%)' },
                     { transform: 'scale(1.1)', boxShadow: '-1px -1px 9px 2px rgb(0 0 0 / 28%)' },
                     { transform: 'scale(1)', boxShadow: 'initial'} ],
                    600);
    }

    animateOnUnfavorite(el) {
        el.animate([ { transform:'scale(1.2)', opacity: 0.8, offset: 0 },
                    { transform:'scale(0.4)', opacity: 0.2, offset: .7 },
                    { transform:'scale(0.1)', opacity: 0.1, offset:  .9},
                    { transform:'scale(0)', opacity: 0, offset:  1}],
                    2000);
    }

    handleSetFavorite(evt) {

        if (evt.target && !evt.target.disabled && evt.detail < 2 ) {
            let el = evt.target;

            el.disabled = true;
            if (!this.favorites.some(fav => fav.PhotoURL__c === el.imgPath)) {
        
                this.animateOnFavorite(el);

                setFavorite({ breed: this.breed, subBreed: this.subBreed, photoURL: el.imgPath })
                            .then(() => {

                                el.favorite = true;
                                refreshApex(this.wiredFavorites).then(() => { el.disabled = false });
                            })
                            .catch((err) => { this.showToastMessage('error', '', err.body.message ); })
                            .finally(() => { el.disabled = false; });
            }
        }
    }

    removeFromFavorites(id) {
        let newFav = [...this.favorites];
        newFav.splice(this.favorites.findIndex( obj => obj.Id === id ), 1);
        this.favorites = newFav;
    }

    handleRemoveFavorite(evt) {
        if (evt.target && !evt.target.disabled) {
            let id = evt.target.dataset.key;
            let el = evt.target;
            el.disabled = true;

            this.animateOnUnfavorite(el);
            
            removeFavorite({ dogId: id })
                            .then(() => {
                                
                                let unfavDog = this.dogPics.find(pic => pic.url === el.imgPath);
                                if (unfavDog) { unfavDog.favorite = false; }
                                let dogCard = this.template.querySelector(`[data-key="${el.imgPath}"]`);
                                if ( dogCard ) { dogCard.favorite = false; }

                                this.removeFromFavorites(id);
                            })
                            .catch((err) => {  this.showToastMessage('error', '', err.body.message ); })
                            .finally(() => { el.disabled = false; });
        }
    }

    showToastMessage(variant = 'info', title = '', message = '') {
        const event = new ShowToastEvent({
            "title": title,
            "variant": variant,
            "message": message
        });
        this.dispatchEvent(event);
    }
}