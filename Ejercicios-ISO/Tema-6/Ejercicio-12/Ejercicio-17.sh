#/bin/bash

# Implementa un shell-script que compruebe si los ficheros pasados por parámetro
# existen. Si existen, se muestra el nombre del fichero, si no existen, se muestra un
# mensaje de error.

if [ $# -ne 0 ]; then

	for fichero in $*; do

		if [ -d $fichero ]; then

			echo "El fichero $fichero existe"

		elif [ -f $fichero ]; then

			echo "el parametro es un archivo, no una carpeta"

		else

			echo "El fichero $fichero no existe"

		fi

	done

else

	echo "dame los ficheros a procesar como parametro"

fi