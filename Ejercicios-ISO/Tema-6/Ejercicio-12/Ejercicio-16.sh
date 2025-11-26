#!/bin/bash

# Realiza un shell-script que pida dos números por teclado. El programa pintará tantos
# asteriscos (*) como indique el número mayor de los dos introducidos.

echo "Dime 2 números:"
read -p " " num1
read -p " " num2

if [ $num1 -gt $num2 ]; then
    mayor=$num1
else
    mayor=$num2
fi

echo "Asteriscos según el número mayor:"
for (( i=0; i<$mayor; i++ )); do
    echo -n "*"
done

echo # Salto de línea al final
echo "Finalizado"
