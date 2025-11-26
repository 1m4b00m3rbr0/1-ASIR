#!/bin/bash

# Implementa un shell-scipt que indique si los ficheros pasados por parámetro existen
# y si son ficheros o directorios.

for archivo in "$*"; do

if [ -e "$archivo" ]; then

        if [ -f "$archivo" ]; then

            echo "El archivo $archivo existe."

        elif [ -d "$archivo" ]; then

            echo "$archivo es un directorio."

        else

            echo "$archivo no es ni fichero ni directorio"
                
        fi

else

    echo "El archivo $archivo no existe."

fi

done