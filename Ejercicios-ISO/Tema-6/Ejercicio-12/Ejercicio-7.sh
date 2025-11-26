#!/bin/bash

# Programa llamado existe al que se le pasa como parámetro un fichero y dice si existe,
# no existe o es un directorio.

if [ -e "$1" ]; then

        if [ -f "$1" ]; then

                echo "El archivo $1 existe."

        elif [ -d "$1" ]; then

                echo "$1 es un directorio."

        else

                echo "$1 no es ni fichero ni directorio"
                
        fi

else

        echo "El archivo $1 no existe."

fi