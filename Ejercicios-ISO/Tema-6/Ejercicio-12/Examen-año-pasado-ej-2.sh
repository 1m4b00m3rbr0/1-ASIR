#!/bin/bash

# Script que solicite la fecha de nacimiento y de la edad.

read -p "dime el año de nacimiento: " nacimiento
echo " "

actual=`date +%Y`

echo "Tu edad es $(( $actual - $nacimiento ))"