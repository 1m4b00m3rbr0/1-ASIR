# 1.- 	Visualiza un listado completo del estado de todos los procesos que se están
# 		ejecutando en el sistema

	top

# 2.- 	Muestra los procesos del usuario root

	top -U root

# 3.- 	Muestra información en tiempo real de la actividad del procesador

	top | grep '%Cpu(s)'

# 3.- 	Haga un sleep 5000 en 2º plano

	sleep 5000 &

# 4.- 	Interrumpa el proceso. Utilice inmediatamente después, el comando "ps" para ver
#		el grado de éxito obtenido.

	kill 23

	ps

# 5.- 	¿Qué diferencias encuentra al ejecutar las siguientes cuatro instrucciones?

# 	a) (sleep 50 ; sleep 55)&

#		Se ejecutan en segundo plano, cuando acaba el primero empieza el segundo

#	b) sleep 60 ; sleep 65 &



#	c) sleep 70& sleep 75&



#	d) sleep 80&;sleep 85&

