1.a) Crea los usuarios prof1 y prof2 y sus carpetas de trabajo

	useradd prof1
	useradd prof1

1.b) Comprueba que los usuarios se han creado correctamente consultando el fichero el sistema correspondiente.

	cat /etc/passwd

1.c) Modifica los usuarios y añádeles un comentario indicando: “Profesores de matemáticas”.

	usermod prof1 -c "profesores de matematicas"
	usermod prof2 -c "profesores de matematicas"

1.d) Comprueba el fichero de usuarios para comprobar que el comentario se ha añadido correctamente. 

	cat /etc/passwd

1.e) Crea el grupo profesores. 

	groupadd profesores

1.f) Comprueba que el grupo se ha creado correctamente, consultado el fichero el sistema correspondiente. 

	cat /etc/group

1.g) Añade los usuarios prof1 y prof2 al grupo profesores. ¿Que se ha modificado en el fichero de grupos de usuario? 

	usermod -a -G profesores prof1
	usermod -a -G profesores prof2

1.h) Si te sitúas en el directorio /home y haces un ls –l, verás que existen las carpetas de trabajo de prof1 y prof2, pero el grupo al que pertenecen estas carpetas son prof1 y prof2 correspondientemente. 

	chown :profesores /home/prof1 /home/prof2

1.i) Una vez cambiados los grupos, revisa los permisos de los directorios de trabajo de prof1 y prof2, para que cumplan los requerimientos indicados en el enunciado. 

	ls -l /home

1.j) Procedemos a comprobar lo que hemos hecho. 

	- Asígnale password a ambos usuarios. 

		passwd prof1
		passwd prof2

	- Logéate en la línea de comandos como prof1 y crea un fichero de texto con contenido en su home. 

		chown -R prof1 /home/prof1
		chown -R prof1 /home/prof2

		chmod 750 /home/prof1
		chmod 750 /home/prof2

		su prof1
		cd
		echo "Hola buenas" >> test.txt

	- Logéate como prof2, comprueba que puedes acceder a la carpeta de trabajo de prof1, leer el archivo creado pero no modificarlo. 

		su prof2
		cat /home/prof1/test.txt
		$ Hola buenas

		echo "mas contenido" >> /home/prof1/test.txt
		$ sh: 2: cannot create /home/prof/test.txt: Permission denied	

2.a) Crea el usuario FP y su carpeta de trabajo. 

	useradd FP
	mkdir /home/FP
	chown FP:FP /home/FP
	chmod 750 /home/FP

2.b) Crea el usuario FP y su carpeta de trabajo. 

	groupadd jefesEstudio
	usermod -a -G jefesEstudio FP
2.c) Para que el usuario FP tenga acceso de lectura a las carpetas de prof1 y prof2, añade el usuario FP al grupo profesores y así tendrá los mismos permisos de acceso que el resto de profesores de matemáticas. 

	usermod -a -G profesores FP

2.d) Asigna contraseña al usuario FP y logeate para comprobar que puedes acceder a las carpetas de trabajo de prof1 y prof2 con permisos de sólo lectura. 

	passwd FP
	 su FP
	$ cd /home/prof1
	$ cd /home/prof2

2.e) Al igual que en la parte 1, cambia el grupo propietario de la carpeta de
trabajo de FP, por el grupo jefesEstudio.

	chown FP:jefesEstudio /home/FP

2.f) Por último, asegúrate que nadie que no sea del grupo de jefes de
estudio pueda acceder a la carpeta de trabajo del usuario FP, dándole
los permisos necesarios.

	
	chmod 750 /home/FP

2.g) Logeate como prof1 y comprueba que no puedes acceder a la carpeta
de trabajo de FP.

	cd /home/FP
	$ sh: 1: cd: can't cd to /home/FP