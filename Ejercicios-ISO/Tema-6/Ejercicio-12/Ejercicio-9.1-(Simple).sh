#!/bin/bash

# Realiza un shell-script, que calcule la potencia de un número. El shell pedirá la base
# y el exponente, devolviendo la potencia.

read -p "Dame la base: " base
echo " "
read -p "Dame el exponente: " exponente
echo " "

exp=$(( $base**$exponente ))

echo "$exp"