#!/bin/bash

# Si se da que hay mas de un argumento, no hacemos nada
if [ ! $# -gt 1 ]; then
	# Asegura que a los find de mas adelante les llega una carpeta,
	# ya sea el argumento, si se da, o la carpeta actual, si no se da ninguno
	if [  $# -eq 0 ]; then
		carpeta='./'
	else
		carpeta=$1
	fi
	if [ -d  $1 ]; then
		# Hace un find a las carpetas segun fichero o archivo t cuenta cuantos nos sale
		arch=`find "$carpeta" -type f | wc -l`
		fich=`find "$carpeta" -type d | wc -l`
		echo "Hay en total $arch archivos y $fich ficheros"
	else
		echo "La carpeta no existe"
	fi
else
	echo "Dame maximo 1 parametro (Tambien puedes no darme ninguno)"
fi
