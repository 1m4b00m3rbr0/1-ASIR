#!/bin/bash

# Asegura que solo se ha pasado 1 argumento
if [ $# -eq 1 ]; then
	echo "solo se han pasado 1 argumento"
	# Si el argumento pasado es un archivo o una carpeta, lo muestra, si no, da un mensaje de error
	if [ -f $1 ]; then
		echo "archivo"
		cat $1
	elif [ -d $1 ]; then
		echo "carpeta"
		ls $1
	else
		echo "el parametro pasado no es un archivo regular ni una carpeta"
	fi
else
	echo "dame solo 1 parametro"
fi
