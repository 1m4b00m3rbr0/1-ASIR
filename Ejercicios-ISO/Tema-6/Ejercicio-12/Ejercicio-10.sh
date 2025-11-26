#!/bin/bash

# Implementar un shell-script que copie todos los ficheros que se le pasen por
# parámetro, al directorio Seguridad. Si directorio no existe, se deberá crear.

if [ $# -gt 0 ]; then

	if [ ! -d $HOME/Seguridad ]; then

		mkdir $HOME/Seguridad

	fi

	for archivo in "$*"; do 

		if [ -e $archivo ]; then

			cp $archivo $HOME/Seguridad/$archivo.bk

			echo "Archivo $archivo hecho"

		else

			echo "El archivo $archivo no existe"

		fi

	done

	echo " "
	echo "finalizado"

else

echo "Pasame parametros"

fi