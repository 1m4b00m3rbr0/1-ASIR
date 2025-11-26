# 1. Encontrar todos los ficheros que terminen en .php 

find / -name "*.php"

# 2. Encontrar todos los ficheros que no terminen con .php

find / -not -name "*.php"

# 3. Buscar todos los ficheros que comiencen por “ca” pero que no 
# terminen con .php

find / -name "ca*" -not -name "*.php"

# 4. Buscar todos los ficheros que comiencen por “a” en multiples 
# rutas de forma conjunta: en tu home y en /dev

find $HOME /dev -name "a*"

# 5. Encontrar los archivos ocultos de tu directorio de trabajo

find $HOME -name ".*"

# 6. Encontrar directorios en vuestro home con permisos 755

find $HOME -perm 755

# 7. Buscar en todo el sistema los ficheros de tu usuario

find / -user $UID

# 8. Buscar en todo el sistema los directorios de tu usuario

find / -user $UID -type d

# 9. Buscar en todo el sistema los ficheros de tu grupo de usuario

find / -group $1000 -type d

# 10. Encontrar todos los archivos modificados en la última hora

find $HOME -mmin -60

# 11. Encontrar todos los archivos de hasta 50 MB de tamaño

find / -size -50M

# 12. Buscar todos los ficheros creados hace menos de 5 minutos y 
# borrarlos

find $HOME -mmin 5 -delete

# 13. Borrar todos los ficheros que tengan como usuario vuestro usuario 
# que empiecen por e y que tenga más de 1K

find $HOME -type f -user $UID -name "e*" -size +1k -delete

# 14. Listar los directorios que se encuentren sólo en un directorio por 
# debajo de vuestro directorio de trabajo, y que tengan como permisos 755

find $HOME -mindepth 2 -perm 755

# 15. Copiar al directorio raíz los ficheros, del nivel 2 y 3 por debajo 
# de vuestro directorio de trabajo que tengan como permisos, ejecución en 
# usuario o permiso de lectura en otros

find $HOME -maxdepth 3 -mindepth 2 -perm /u=x,o=r -exec cp -r {} $HOME \;

# 16. Copiar los ficheros del directorio actual, que tengan como permisos 
# que el usuario, el grupo u otros puedan escribir. Los ficheros se 
#copiaran con el nombre mismo-nombre_copia

find $HOME -type f -perm /u=w,g=w,o=w -exec cp -r {} {}_copia \;

# 17. Borrar aquellos ficheros del directorio actual que tengan permisos
# de lectura para el usuario y escritura para el grupo y cuyo nombre 
# termine en “_copia”

find $HOME -type f -perm /u=r,g=w -name "*_copia" -exec rm -r {} \;

# 18. Busca los ficheros en /etc que tengan permiso de lectura sin 
# entrar en subdirectorios

find /etc -type f -perm /ugo=r -maxdepth 1

# 19. Crear un fichero llamado fichero1. Después crear 2 ficheros 
# llamados fichero2 y fichero3. Encontrar aquellos ficheros que sea 
# hayan creados posteriormente a fichero1

find -newer fichero1 -type f

# 20. Modifica fichero2, fichero3 y fichero1 por ese orden con el 
# contenido que desees. Busca los ficheros que se hayan modificado 
# más recientemente a la modificación de fichero2

find -type f -cnewer fichero2

# 21. Entra en fichero3, salte. Busca los ficheros cuyo acceso 
# sea más reciente.

find -type f -anewer fichero3

# 22. Ejercicio con complejidad muy alta. Buscar en tu directorio 
# de trabajo los archivos mayores de 150 KB o menores de 10KB y que 
# pertenezcan al root o a vuestro usuario, muestra en el listado de 
# fichero los permisos de los ficheros y el usuario al que pertenecen.

find $HOME -type f \( -size +150k -o -size -10k \) -a \( -user $UID -o -user root \) -exec ls -l {} \;