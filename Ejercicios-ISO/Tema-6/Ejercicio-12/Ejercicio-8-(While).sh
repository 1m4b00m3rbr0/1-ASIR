#!/bin/bash

# Realiza un shell-script que muestre todos los números pares, desde el 0 hasta el 100.

	num=0

while [ $num -le 100 ]; do

	echo $num

	num=$(( $num + 2 ))

done