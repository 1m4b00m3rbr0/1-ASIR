#!/bin/bash

#Limpia pantalla

        clear

# Declarar variables

        read -p "Dime el primer numero:  " a
        read -p "Dime el segundo numero:  " b

# Operaciones

        d=$(( $a - $b ))

# Mostrar contenido

        echo " "
        echo "El resultado es:  "$d


