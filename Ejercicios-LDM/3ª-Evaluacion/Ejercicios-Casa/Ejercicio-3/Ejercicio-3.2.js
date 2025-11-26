alert("Ejercicio 2")
let recorrido = prompt("¿Dime cuantos Km ha hecho tu coche?")
let consumido = prompt("¿Y cuantos litros ha consumido hasta ahora?")
kml = recorrido/consumido;
kml = Math.floor(kml*100)/100;
alert("Perfecto, tu coche consume " + kml + "Km/l" )