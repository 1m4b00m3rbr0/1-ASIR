#!/bin/bash

#Asegura que solo se pasa 1 ususario
if [ $# -eq 1 ];then
	# Corta el nombre de ususario de las sesiones iniciadas
	usrwho=`who #| cut -d" " -f1`
	# Cuenta el numero de esas sesiones que sean de el ususario nombrado
	# Intente hacerlo en una sola variable pero por alguna razon no me
	# hace a partir del grep aun haiendo copiado la contiuacion del comando
	# tal y como esta abajo
	count=`echo $usrwho | grep "$1 " | wc -l`
	echo $usrwho
	echo $count
	# Si existe al menos una sesion de usuario, te lo dice, si no te dice que no hay ninguna
	if [ $count -ge 1 ]; then
		echo "El usuario tiene abierta $count sesiones"
	else
		echo "Ese usuario no tiene abierta ninguna sesion"
	fi
else
	echo "dame solo el nombre de un usuario"
fi
