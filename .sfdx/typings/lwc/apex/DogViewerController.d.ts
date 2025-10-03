declare module "@salesforce/apex/DogViewerController.getFavorites" {
  export default function getFavorites(): Promise<any>;
}
declare module "@salesforce/apex/DogViewerController.saveAsFavorite" {
  export default function saveAsFavorite(param: {breed: any, subBreed: any, photoURL: any}): Promise<any>;
}
declare module "@salesforce/apex/DogViewerController.removeFavorite" {
  export default function removeFavorite(param: {dogId: any}): Promise<any>;
}
