alert("Ejercicio 3")
alert("Te voy a preguntar algunos datos sobre ti")
let nombreCompleto = prompt("¿Como te llamas?");
let partes = nombreCompleto.split(' ');
let nombre = partes[0];
let apellido1 = partes[1];
let apellido2 = partes[2];

let direccion = prompt("¿Donde vives?")
let viveEn = prompt("¿Que codigo postal, ciudad y pais?")
let partes2 = viveEn.split('-');
let CodPostal = partes2[0];
let ciudad = partes2[1];
let pais = partes2[2];


alert("Te voy a escribir una invitacion para la fiesta de fin de curso")
document.write(nombre + " " + apellido1 + " " + apellido2 + ", Deberia de haberte llegado esta carta a tu casa en " + direccion + " con codigo postal en " + CodPostal + " en la ciudad de " + ciudad + " del pais " + pais + ". ESTAS INVITADO A LA FIESTA DE FIN DE CURSO QUE TENDRÁ LUGAR …. ¡NO FALTES!")