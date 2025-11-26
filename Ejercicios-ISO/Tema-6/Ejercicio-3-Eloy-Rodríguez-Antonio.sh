# 1. Cree un directorio que se llame D1 colgando de su directorio de trabajo. ¿Con qué permisos
# se crea?

	mkdir $HOME/D1 
	ls -l

# 2. Cambie los permisos con chmod de forma que están activados todos menos los de ejecución.
# Cree otro directorio hijo de D1 llamado D2. ¿Qué ocurre? 

	chmod 666 $HOME/D1
	mkdir $HOME/D1/D2
	# Da error al no poder ejecutar dentro