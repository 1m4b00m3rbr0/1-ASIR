#!/bin/bash

# Limpia pantalla

clear

# Operaciones y resultados

if [ $# -eq 3 ]; then

        echo "Correcto"

        # Busca que $1 sea el mayor

        mayor=$1

        if [ $2 -gt $mayor ]; then

                mayor=$2

        fi

        if [ $3 -gt $mayor ]; then

                mayor=$3

        fi

        echo "$mayor es el mayor"
else

        echo "Debe ejecutar con 3 parametros"

fi