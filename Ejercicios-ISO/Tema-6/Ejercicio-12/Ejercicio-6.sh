#!/bin/bash

# Programa que reciba dos numeros como parametro y devuelva la suma si el primero
# es mayor que el segundo y la resta en caso contrario.

# Limpia pantalla

clear

# Operaciones y resultados
if [ $# -eq 2 ]; then

        if [ $2 -gt $1 ]; then

                echo "Resta"
                echo " "

                op=$(($1-$2))

        else

                echo "Suma"
                echo " "

                op=$(($1+$2))

        fi

        echo "El resultado es $op"



else

        echo "dame 2 parametros"

fi