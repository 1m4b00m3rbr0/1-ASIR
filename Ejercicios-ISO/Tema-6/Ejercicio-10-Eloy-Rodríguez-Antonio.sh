# Grupos alumnos por grupo con profesor dentro

	addgroup grupo1 --gid 1100 #GID 1100
	addgroup grupo2 --gid 1101 #GID 1101

	addgroup alumnos --gid 1102 #GID 1101

# Usuarios necesarios

	useradd -m -u 1104 -G 1100,1101 -s /bin/bash profesor

	useradd --create-home --uid 1105 --groups 1100,1102 --shell /bin/bash alumno1
	useradd --create-home --uid 1106 --groups 1100,1102 --shell /bin/bash alumno2
	useradd --create-home --uid 1107 --groups 1101,1102 --shell /bin/bash alumno3 
	useradd --create-home --uid 1108 --groups 1101,1102 --shell /bin/bash alumno4

# Carpetas home para los usuarios

	touch /home/alumno{1..4}/practica_individual
	chmod 740 /home/alumno{1..4}/practica_individual

	chown alumno1:profesor /home/alumno1
	chown alumno2:profesor /home/alumno2
	chown alumno3:profesor /home/alumno3
	chown alumno4:profesor /home/alumno4

	chown alumno1:profesor /home/alumno1/practica_individual
	chown alumno2:profesor /home/alumno2/practica_individual
	chown alumno3:profesor /home/alumno3/practica_individual
	chown alumno4:profesor /home/alumno4/practica_individual

# Carpetas compartidas por grupos

	mkdir /home/grupo{1..2} --mode 2570
	
	chown profesor:grupo1 /home/grupo1
	chown profesor:grupo2 /home/grupo2

# Segunda entrada, hace que los usuarios de otro grupo no
# pueda entrar, pero que el profesor pueda entrar, solo 
# con permisos de lectura

	mkdir  /home/grupo1/alumnos-1 --mode 2570
	chown root:alumnos-1 /home/grupo1/alumnos-1

	mkdir  /home/grupo2/alumnos-2 --mode 2750
	chown root:alumnos-2 /home/grupo2/alumnos-2

# Crear los ficheros de clase que se pueden leer por todos

	chmod 1071 /home/clase_linux
	chown profesor:alumnos /home/clase_linux

	chown alumno1:alumnos /home/clase_linux/alumno1
	chown alumno2:alumnos /home/clase_linux/alumno2
	chown alumno3:alumnos /home/clase_linux/alumno3
	chown alumno4:alumnos /home/clase_linux/alumno4