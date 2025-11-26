#!/bin/bash

# Realiza un shell-script que realice una
# división de dos números que se pasen por parámetro por el método de las restas.

	dividendo=$1
	divisor=$2

if [ $# -eq 2 ]; then

	if [ $divisor -eq 0 ]; then

		echo "el divisor no puede ser 0"
		exit 1

	else

		for (( i=0; $dividendo >= $divisor; i++ )); do

			dividendo=$(( $dividendo - $divisor ))

    	done

    echo "El resultado de la division es $i"

	fi

elif [ $# -ne 2 ]; then

	echo "Dame 2 parametros nada mas"

fi