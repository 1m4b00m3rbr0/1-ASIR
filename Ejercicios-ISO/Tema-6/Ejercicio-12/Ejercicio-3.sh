#!/bin/bash

# Programa que visualice un mensaje de error si no se le pasan parámetros, y que los
# visualice si se le pasan.

# Limpia pantalla

        clear

# Operaciones y resultados

        if [ $# -eq 0 ]; then

                echo "No has puesto ningun parametro"

        else

                echo $1 $2 $3

        fi