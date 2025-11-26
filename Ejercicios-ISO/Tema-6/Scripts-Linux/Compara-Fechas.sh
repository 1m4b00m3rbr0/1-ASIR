#!/bin/bash

# Limpia pantalla

        clear

# Recoge las variables

        read -p "dime el primer numero " a
        read -p "dime el segundo numero " b
        echo " "

# Operaciones y resultados

        if [ $a -gt $b ]; then

                echo " $a es el mayor y $b es el menor"

        else

                echo " $b es el mayor y $a es el menor"

        fi
