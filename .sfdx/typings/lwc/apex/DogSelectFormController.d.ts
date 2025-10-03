declare module "@salesforce/apex/DogSelectFormController.fetchAllBreeds" {
  export default function fetchAllBreeds(): Promise<any>;
}
declare module "@salesforce/apex/DogSelectFormController.fetchImages" {
  export default function fetchImages(param: {breed: any, subBreed: any}): Promise<any>;
}
