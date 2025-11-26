#!/bin/bash

# Realiza un shell-script que permita recibir, al menos, dos parámetros. El primero
# serán opciones, y el segundo un fichero. Si el primer parámetro es -e, el shell
# ejecutará el programa que se pasa como segundo parámetro, si el primer parámetro
# es -m, el shell mostrará el contenido del fichero pasado como segundo parámetro.

clear

if [ $# -ne 2 ]; then

    echo "Dame 2 parametros"
    exit 1

fi

opcion=$1
archivo=$2

if [ ! -e "$archivo" ]; then

    echo "El archivo $archivo no existe."
    exit 1

fi

case $opcion in

    -e)
        echo "Ejecutando el programa $archivo"
        ./"$archivo"
        ;;

    -m)
        echo "Mostrando el contenido del archivo $archivo"
        cat "$archivo"
        ;;

    *)
        echo "Opción no válida: $opcion. Las opciones válidas son -e y -m."
        exit 1
        ;;

esac