#!/bin/bash

# Limpia pantalla

clear

# Operaciones y resultados

if [ $# -eq 3 ]; then

        echo "Correcto"

        if [ $1 -gt $2 ]; then

                if [ $1 -gt $3 ]; then

                        echo "$1 es el mayor"

                else

                        echo "$3 es el mayor"

                fi

        else

                if [ $2 -gt $3 ]; then

                        echo "$2 es el mayor"

                else

                        echo "$3 es el mayor"

                fi

        fi
else

        echo "Debe ejecutar con 3 parametros"

fi