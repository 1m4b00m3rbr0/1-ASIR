#!/bin/bash

# Programa que visualice mensaje de error si no se le pasan parametros.

# Limpia pantalla

        clear

# Operaciones y resultados

        if [ $# -eq 0 ]; then

                echo "No has puesto ningun parametro"

        else

                echo "Has puesto parámetros"

        fi