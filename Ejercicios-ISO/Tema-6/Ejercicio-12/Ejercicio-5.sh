#!/bin/bash

# Programa que acepte dos numeros como par  metro y diga si el primero es mayor,
# menor o si son iguales.

# Limpia pantalla

clear

# Operaciones y resultados
if [ $# -eq 2 ]; then

        if [ $1 -eq $2 ]; then

                echo "Los parametros son iguales"

                else



                if [ $2 -gt $1 ]; then

                        echo "$2 es mayor que $1"

                elif [ $2 -lt $1 ]; then


                        echo "$1 es mayor que $2"

                else 
                        echo "los numeros son iguales"

                fi

        else

                echo "Debe ejecutar con 2 parametros"

        fi

fi