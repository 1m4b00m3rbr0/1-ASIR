#!/bin/bash

# Implementa un shell-script, que permita intercambiar el nombre de 2 ficheros
# pasados por parámetro.

if [ $# -eq 2 ]; then

		if [[ -e $1 && -e $2 ]]; then

			dir1=$(dirname "$1")
        	dir2=$(dirname "$2")
        	file1=$(basename "$1")
        	file2=$(basename "$2")

    		mv "$1" "$dir1/$file2.tmp"
        	mv "$2" "$dir2/$file1"
        	mv "$dir1/$file2.tmp" "$dir1/$file2"

		elif [ !  -e $1 ]; then

			echo "El archivo $1 no existe"
			echo ""

		elif [ !  -e $2 ]; then

			echo "El archivo $2 no existe"
			echo ""


		fi

	echo " "
	echo " "
	echo "Finalizado"

else

echo "Pasame solo 2 parametros"

fi