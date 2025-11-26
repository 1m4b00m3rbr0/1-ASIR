let vari1 = prompt("Dale el valor que quieras")
let vari2 = prompt("Tambien a esta otra")
document.write("La primera variable vale " + vari1 + "<br>")
document.write("La segunda variable vale " + vari2 + "<br>")
let tempvar = vari1
vari1 = vari2
vari2 = tempvar
document.write("La primera variable ahora vale " + vari1 + "<br>")
document.write("La segunda variable ahora vale " + vari2 + "<br>")