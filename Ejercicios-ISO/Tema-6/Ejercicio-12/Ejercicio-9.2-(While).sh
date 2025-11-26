
#!/bin/bash

# Realiza un shell-script que realice una
# división de dos números que se pasen por parámetro por el método de las restas.

	dividendo=$1
	divisor=$2
	cociente=0

if [ $# -eq 2 ]; then

	if [ $dividendo -ge $divisor ]; then

		while [ $dividendo -ge $divisor ]; do

        	dividendo=$((dividendo - divisor))
        	cociente=$((cociente + 1))

    	done

    echo "El resultado de la division es $cociente"

	else

		echo "No soy capaz de darte resultados menores que 0"

	fi

elif [ $# -ne 2 ]; then

	echo "Dame 2 parametros nada mas"

fi