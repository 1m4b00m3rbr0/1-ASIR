#!/bin/bash

# Asegura que al menos hay 1 parametro
if [ $# -ge 1 ]; then
	# Pregunta si estas seguro de borrarlos
	echo "¿estas seguro de que los quieres borrar?"
	read -p " " confirmacion
	echo " "
	if [ $confirmacion == 'si' ]; then
		# Asegura que existan y que sean fichero cada uno de los archivos pasados
		for archivo in $*; do
			if [ -f $archivo ];then
				rm $archivo
				echo "El archivo $archivo se ha borrado"
			elif [ ! -f $archivo ]; then
				echo "el archivo $archivo no existe"
			fi
		done
	else
		echo "ok, pues cancelamos"
		exit 1
	fi
else
	echo "pasame al menos 1 parametro"
fi
