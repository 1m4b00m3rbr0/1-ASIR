#!/bin/bash

# Script que reciba por parametro el nombre del usuario,
# compruebe que existe y diga sus grupos

if [ $# -eq 1 ]; then

	existe=`grep "^$1:" /etc/passwd | wc -l`

	if [ $existe -eq 1 ]; then

		groups $1

	else

		echo "El usuario $1 no existe"
		exit 1

	fi

fi