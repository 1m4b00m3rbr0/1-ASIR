#!/bin/bash

# Realiza un shell-script que muestre todos los números pares, desde el 0 hasta el 100.

for (( i=0; i<=100; i++ )); do

	num=$((i%2))

	# Si se quisieran los que son impares se puede poner en el if "! $num -eq 0"
	if [ $num -eq 0 ]; then

		echo "$i"

	fi

done