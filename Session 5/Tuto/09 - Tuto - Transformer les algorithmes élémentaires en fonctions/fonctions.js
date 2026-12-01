let notes1 = [12, 14, 16];
let notes2 = [10, 20, 15, 29];

function calculerSomme(tableau) {
    let somme = 0;
    for (let i = 0; i < tableau.length; i++) {
        somme += tableau[i];
    }
    return somme / tableau.length;
}


console.log("Somme 1 : " + calculerSomme(notes1));
console.log("Somme 2 : " + calculerSomme(notes2));