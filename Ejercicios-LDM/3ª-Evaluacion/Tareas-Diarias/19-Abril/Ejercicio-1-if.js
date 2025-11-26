let personaIf = prompt("Como te llamas");
let numHijosIf = parseInt(prompt("Cuantos hijos tienes?"));
let cuotaIf = 20
if (numHijosIf === 2) {
    cuotaIf = cuotaIf - (cuotaIf * 0.15);
} else if (numHijosIf === 3) {
    cuotaIf = cuotaIf - (cuotaIf * 0.20);
} else if (numHijosIf >= 4) {
    cuotaIf = cuotaIf - (cuotaIf * 0.25);
}
document.write(personaIf + " tienes que pagar en total " + cuotaIf + "€")