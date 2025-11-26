let personaSwitch = prompt("Como te llamas");
let numHijosSwitch = parseInt(prompt("Cuantos hijos tienes?"));
let cuotaSwitch = 20
switch (numHijosSwitch) {
    case 2:
        cuotaSwitch -= cuotaSwitch * 0.15;
    break;
    case 3:
        cuotaSwitch -= cuotaSwitch * 0.20;
    break;
    case (numHijosSwitch >= 4):
        cuotaSwitch -= cuotaSwitch * 0.25;
    break;
}
document.write(personaSwitch + " tienes que pagar en total " + cuotaSwitch + "€")