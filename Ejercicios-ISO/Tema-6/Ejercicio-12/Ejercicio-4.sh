#!/bin/bash

# Programa que reciba dos números y diga cuál es el mayor

# Limpia pantalla

clear

# Operaciones y resultados

if [ $# -eq 2 ]; then

        echo "Correcto"

        # Busca que $1 sea el mayor

        mayor=$1
        menor=$1

        if [ $2 -gt $mayor ]; then

                mayor=$2

        else

                menor=$2

        fi

        echo "$mayor es el mayor"
        echo "$menor es el menor"

else

        echo "Debe ejecutar con 2 parametros"

fi