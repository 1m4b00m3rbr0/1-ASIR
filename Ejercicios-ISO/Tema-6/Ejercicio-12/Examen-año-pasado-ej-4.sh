#!/bin/bash

# Sumar todos los numeros que se den por parametro

for numero in $*; do

	resultado=$(( $resultado + $numero ))

done

	echo "$resultado"