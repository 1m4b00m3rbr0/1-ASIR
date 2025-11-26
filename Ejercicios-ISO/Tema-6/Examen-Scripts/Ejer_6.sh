#!/bin/bash

# Mientras que no digas que si quieres salir, que te mantenga dentro
# No he sabido implementar que sepa que es un numero
salir="no"
while [ $salir != "si" ]; do
	echo "Dime un numero"
	read -p " " num
	res=$((num*2))
	echo $res
	read -p "¿Quieres salir?" salir
done
