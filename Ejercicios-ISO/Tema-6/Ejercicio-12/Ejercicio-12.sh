#!/bin/bash

# Realiza un shell-script que muestre el nombre de cada uno de los ficheros pasados
# por parámetro y visualice su contenido por pantalla.

if [ $# -gt 0 ]; then

	for archivo in "$*"; do 

		if [ -e $archivo ]; then

			echo "$archivo"
			echo " "
			cat $archivo
			echo " "

		else

			echo "El archivo con nombre $archivo no existe"

		fi

	done

	echo " "
	echo " "
	echo "Finalizado"

else

echo "Pasame parametros"

fi