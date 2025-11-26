#!/bin/bash

# Asegura que hayan solo 2 parametros
if [ $# -eq 2 ];then
	echo "2 parametros"
	# Asegura la existencia de los 2 parametros pasados como ficheros
	if [ -f $1 ] && [ -f $2 ]; then
		cat "$1" >>  $2
	# Si estos no existen te dan una salida de error personalizada
	elif [ ! -f $1 ]; then
		echo "$1 no existe"
	elif [ ! -f $2 ]; then
		echo "$2 no existe"
	fi
else
	echo "dame 2 parametros nada mas"
fi
