import { LightningElement, api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import fetchAllBreeds from '@salesforce/apex/DogSelectFormController.fetchAllBreeds';
import fetchImages from '@salesforce/apex/DogSelectFormController.fetchImages';

import { capitalize } from 'c/textUtils';

export default class DogSelectForm extends LightningElement {

    // breed selected
    breedOptions = [];
    subBreedOptions = [];
    breeds = [];
    relatedSubBreeds = [];
    selectedBreed = '';
    selectedSubBreed = '';
    
    @api
    get disableBtn() {
        return this.selectedBreed == '';
    }

    @api
    get hasSubBreed() {
        return this.relatedSubBreeds.length > 0;
    }

    connectedCallback() {
        this.fetchOptions();
    }

    reduceCallback = (prev, curr) => {
        return [... prev, {value: curr, label: capitalize(curr)}];
    }

    populateBreeds(breeds) {
        this.breeds = breeds; 
        this.breedOptions = Object.keys(breeds).reduce(this.reduceCallback, []); 
    }

    populateSubBreeds(subBreeds) {
        this.selectedSubBreed = '';
        if (subBreeds) {
            this.relatedSubBreeds = subBreeds;
            this.subBreedOptions = subBreeds.reduce(this.reduceCallback, []); 
        }
    }
    
    fetchOptions() {
        fetchAllBreeds()
            .then((result) => {
                if (result?.message) {
                    this.populateBreeds(result.message);
                }
            })
            .catch(this.callbackError);
    }

    fetchDogs() {
        fetchImages({ breed: this.selectedBreed, subBreed: this.selectedSubBreed })
            .then((result) => {
                if (result?.message) {
                    const event = new CustomEvent(
                        'dogsfetched',
                        {detail: {
                                'breed': this.selectedBreed,
                                'subBreed': this.selectedSubBreed,
                                'pics' : result.message 
                        }}
                    );
                    this.dispatchEvent(event);
                } else {
                    this.showToastMessage('error', 'We had a problem fetching the dog pics &#128532;');
                }
            })
            .catch(this.callbackError);
    }
    
    callbackError = (err) => {
        if (err?.body?.message) {
            this.showToastMessage('error', 'Error retrieving records.', err.body.message);
        } else {
            this.showToastMessage('error', 'Error retrieving records.', err.toString());
        }
    }

    breedSelected(evt) {
        this.selectedBreed = evt.detail.value;
        this.populateSubBreeds(this.breeds[this.selectedBreed]);
    }

    subBreedSelected(evt) {
        this.selectedSubBreed = evt.detail.value;
        this.relatedSubBreeds = this.breeds[this.selectedBreed];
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