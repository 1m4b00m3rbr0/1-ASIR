#!/bin/bash

# Asegura la existencia de un parametro
if [ $# -ge 1 ]; then
	# por cada parametro le da permisos si existe
	for parametro in $*; do
		if [ -e $parametro ]; then
			chmod o+x $parametro
			echo "$parametro hecho"
		else
			echo "el parametro $parametro no existe"
		fi
	done
else
	echo "pasame algun parametro"
fi
