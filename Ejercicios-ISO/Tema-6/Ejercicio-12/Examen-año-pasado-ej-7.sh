#!/bin/bash

# Script que busque los archivos vacios del home del
# usuario como primer parametro, buscara los archivos
# vacios de su home, el segundo parametro determinara
# que hacer con los ficheros, si se usa -l crea una lista
# con los archivos vacios encontrados, con -m los mueve a
# la carpeta vacios

if [ $# -eq 2 ]; then

	existe=`grep "^$1:" /etc/passwd | wc -l`

	if [ $existe == 1 ]; then

		carpeta=`grep "^$1:" /etc/passwd | cut -d':' -f6`

		if [ $2 == "-l" ]; then

			find $carpeta -empty >> $HOME/ficherovacio.txt

			echo "correcto"

		elif [ $2 == "-m" ]; then

			if [ ! -d $HOME/vacio ]; then

				mkdir $HOME/vacio

			fi

				find $carpeta -empty -exec mv {} "$HOME/vacio" \; 2> /dev/null

		else

			echo "el parametro no existe"
			exit 1

		fi

	else

		echo "El usuario $1 no existe"
		exit 1

	fi

else

	echo "Dame solo 2 parametros"

fi