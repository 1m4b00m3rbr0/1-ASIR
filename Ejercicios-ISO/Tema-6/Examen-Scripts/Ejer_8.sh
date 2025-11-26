#!/bin/bash

# NO ACABADO

if [ $# -eq 2 ]; then
	grep "^$1:" /etc/passwd >/dev/null
	if [ $? -eq 0 ]; then
		case $2 in
			-p)
				who 
				top -u "$1"
			;;
			-u)
				grep "^$1:" /etc/passwd | cut -d":" -f1,5,6,7
			;;
			--help)
				echo './Script [USUARIO] [MODO]'
				echo " "
				echo ' -p		Muestra los procesos de el ususario'
				echo " "
				echo ' -b		Muestra el login, el nombre completo, su home, su shell y sus sesiones abiertas'
				echo " "
				echo ' --help 		Muestra la ayuda del Script'
			;;
			*)
				echo "Argumentos incorrectos"
			;;
		esac
	elif [ $? -eq 1 ]; then
		echo "El usuario $1 no existe"
	fi
else
	echo "Pasame solo 2 argumentos"
fi
