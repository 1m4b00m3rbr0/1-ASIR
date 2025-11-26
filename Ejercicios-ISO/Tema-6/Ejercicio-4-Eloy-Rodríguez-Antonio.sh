# 1. Crear  un fichero f1, modifica los permisos para que todos los usuarios puedan modificarlo. Realizar el ejercicio indicando: 

	mkdir f1

# 	a) Los permisos en octal. 

		chmod 777 f1

#	b) Los permisos en formato simbólico. 

		chmod ugo+rwx

# 2. Cambiar los permisos de f1 para que solo el propietario pueda leerlo y nadie pueda modificarlo. Realizar el ejercicio indicando: 

#	a) Los permisos en octal. 

		chmod 400 f1

# 	b) Los permisos en formato simbólico. 

		chmod o+rwx

# 3. Crear un directorio test y cambiar permisos para que todos los usuarios puedan leer y escribir pero nadie pueda ejecutar. Realizar el ejercicio indicando: 

	mkdir test

# 	a) Los permisos en octal. 

		chmod 666 test

#	b) Los permisos en formato simbólico. 

		chmod ugo+rwx

