#!/bin/bash

# Script que reciba como parametro una extension de
# archivo y determine la cantidad de archivos de esa extension en el directorio actual

if [ $# -eq 1 ]; then

	find ./ -type f -iname "*.$1" | wc -l

else

	echo "dame solo un parametro"
	exit 1

fi