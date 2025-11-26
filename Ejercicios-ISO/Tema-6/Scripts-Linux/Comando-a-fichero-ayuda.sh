#!/bin/bash

# Dise  ar un script que se le pase como unico parametro un comando de shell script.
# Crear una carpeta llamada "Comandos" y dentro un fichero llamado ayuda.txt.
# Debe tener la ayuda del comando introducido como comando.

clear

$1 --help &> /dev/null

if [ $? -ne 0 ]; then
        echo "El comando no existe"
else
        if [ $# -eq 1 ]; then
                if [ -d $HOME/comandos ]; then
                        $1 --help > $HOME/comandos/ayuda-$1.txt
                        echo "Archivo creado"
                else
                        mkdir $HOME/comandos
                        $1 --help > $HOME/comandos/ayuda-$1.txt
                        echo "Archivo creado"
                fi
        else
                echo "Dame un parametro solo"
        fi
fi