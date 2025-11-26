-- 3.   Obtener el nombre, país y fecha de la botadura de todos los barcos de la base de datos.

            SELECT NOMBRE, PAIS, FECHABOTADURA
            FROM BARCOS;
    
-- 4.   Obtener toda la información de todos los tipos de barcos.

            SELECT *
            FROM TIPOS_BARCO;
    
-- 5.   Recuperar todas las filas de la tabla batallas renombrando la columna codbatalla como Código
--      de la batalla y fecha como Fecha de la batalla.

            SELECT CODBATALLA "Código de la batalla", FECHA "Fecha de la batalla"
            FROM BATALLAS;
            
-- 6.   Obtener todos los códigos de tipo de barco que pueden existir en nuestra base de datos.

            SELECT CODTIPO, DESCRIPCION
            FROM TIPOS_BARCO;
            
-- 7.   Obtener, para todos los tipos de barco de nuestra base de datos, la descripción y el campo
--      número de armas, este último incrementado en un 50%.
            
           SELECT DESCRIPCION, NUMARMAS*1.5
           FROM TIPOS_BARCO;
           
-- 8.   Obtener una lista de todas las batallas de la base de datos donde cada batalla se presente de la
--      siguiente forma: La batalla de código XXX tuvo lugar en la fecha XX-XX-XXXX.

            SELECT 'La batalla de código ' || CODBATALLA || ' tuvo lugar en la fecha ' || TO_CHAR(FECHA,'DD-MM-YYYY')
            FROM BATALLAS;
            
-- 9.   Obtener cuáles son los códigos de tipo de barco para los que existe algún barco en nuestra base
--      de datos.

            SELECT DISTINCT CODTIPO
            FROM BARCOS;
            
--              DISTINCT SELECCIONA LOS VALORES IGUALES Y LOS ELIMINA EN LA VISTA DE LA CONSULTA, 
--              EN EL EJERCICIO 10 O EL 32 SE PUEDE VER MEJOR

-- 10.  Obtener cuáles son los códigos de tipo de barco junto con el país de procedencia para los que
--      existe algún barco en nuestra base de datos.

            SELECT DISTINCT CODTIPO, PAIS
            FROM BARCOS
            ORDER BY PAIS, CODTIPO ASC;
            
-- 11.  Obtener los tipos de barco cuyo número de armas sea superior a 30.

            SELECT *
            FROM TIPOS_BARCO
            WHERE NUMARMAS >= 30;
            
-- 12. Obtener todos los barcos cuya nombre sea mayor o igual que NEPTUNO.

            SELECT *
            FROM BARCOS
            WHERE NOMBRE >= 'NEPTUNO';
            
-- 13. Obtener la fecha de las batallas realizadas antes del 1-3-1770.

            SELECT FECHA
            FROM BATALLAS
            WHERE FECHA < TO_DATE('01-03-1770','DD-MM-YYYY');
            
-- 14. Obtener los nombres y países de origen de aquellos barcos que sean de tipo 1 y de nombre
--     menor a NEPTUNO

            SELECT NOMBRE, PAIS
            FROM BARCOS
            WHERE CODTIPO = 1 AND NOMBRE < 'NEPTUNO';
            
-- 15.  Obtener toda la información de los tipos de barcos que desplacen menos de 2000 toneladas o
--      tengan más de 60 armas.
            
            SELECT *
            FROM TIPOS_BARCO
            WHERE DESPLAZAMIENTO < 2000 OR NUMARMAS > 60;
            
-- 16.  Obtener aquellos barcos que sean de INGLATERRA o de FRANCIA y cuyo tipo sea el 3.
            
            SELECT *
            FROM BARCOS
            WHERE (PAIS = 'INGLATERRA' OR PAIS = 'FRANCIA') AND CODTIPO = 3;
            
-- 17.  Obtener aquellas batallas que tuvieron entre el 1-1-1780 y 31-12-1799.

            SELECT CODBATALLA, NOMBRE, TO_CHAR(FECHA,'DD-MM-YYYY') FECHA
            FROM BATALLAS
            WHERE FECHA BETWEEN '1-1-1780' AND '31-12-1799';
            
-- 18.  Obtener todos aquellos barcos que sean del tipo 1,3,5 ó 7.

            SELECT *
            FROM BARCOS
            WHERE CODTIPO IN (1,3,5,7);
            
-- 19.  Obtener todos aquellas batallas que tengan la fecha de realización a NULL

            SELECT *
            FROM BATALLAS
            WHERE FECHA IS NULL;
            
-- 20.  Obtener todos aquellas batallas que tengan la fecha de realización a no NULL y cuyo nombre
--      esté entre CABO y LUGO.
            
            SELECT *
            FROM BATALLAS
            WHERE FECHA IS NOT NULL AND NOMBRE BETWEEN 'CABO' AND 'LUGO';
            
-- 21.  Obtener todos los nombres de los barcos que comiencen por B y que contengan el carácter
--      Subrayado en el mismo.
            
            SELECT *
            FROM BARCOS
            WHERE NOMBRE LIKE 'B%$_%' ESCAPE '$';
            
-- 22.  Obtener todos los nombres de los barcos para los que el nombre tenga una A como segundo
--      carácter.
            
            SELECT NOMBRE
            FROM BARCOS
            WHERE NOMBRE LIKE '_A%';
            
-- 23.  Hallar el producto cartesiano de las tablas TIPOS_BARCO y BARCOS. Estudiar el resultado
--      de esa consulta. ¿Por qué produce ese número tan alto de filas?.
            
            SELECT *
            FROM TIPOS_BARCO,BARCOS;
            
-- 24.  Obtener una lista con los códigos de los barcos, su nombre y la descripción del tipo de barco al
--      que pertenece.

            SELECT B.CODBARCO, B.NOMBRE, TB.DESCRIPCION
            FROM BARCOS B
            JOIN TIPOS_BARCO TB ON (TB.CODTIPO = B.CODTIPO);
            
-- 25.  Obtener la lista de los barcos ingleses, reflejando su código de barco, nombre, código de tipo y
--      descripción del tipo de barco 
            
            SELECT B.CODBARCO, B.NOMBRE, B.CODTIPO, TB.DESCRIPCION
            FROM BARCOS B
            JOIN TIPOS_BARCO TB ON (TB.CODTIPO = B.CODTIPO)
            WHERE B.PAIS = 'INGLATERRA';
            
-- 26.  Obtener la lista de los barcos dañados en alguna batalla, mostrando para cada barco su código,
--      nombre, país y porcentaje de daños sufridos.
            
            SELECT B.CODBARCO, NOMBRE, PAIS, R.PCTPERDIDAS
            FROM BARCOS B
            JOIN RESULTADOS R ON (R.CODBARCO = B.CODBARCO);
            
-- 27.  Obtener un listado del nombre de cada barco junto con el de su jefe de escuadra.
            
            SELECT B1.NOMBRE "BARCO", B2.NOMBRE "JEFE DE ESCUADRA"
            FROM BARCOS B1
            JOIN BARCOS B2 ON (B1.CODJEFESC = B2.CODBARCO);
            
-- 28.  Obtener un listado de los tipos de barcos existentes junto con todos los barcos que existan para
--      ese tipo. Deben aparecer las columnas código de tipo, descripción, código de barco, nombre de
--      barco y país. Si no existen barcos para el tipo de barco mostrar únicamente la información del
--      tipo.

            SELECT B.CODTIPO, TB.DESCRIPCION, CODBARCO, NOMBRE, PAIS
            FROM TIPOS_BARCO TB
            JOIN BARCOS B ON (B.CODTIPO = TB.CODTIPO)
            ORDER BY TB.DESCRIPCION ASC;
            
-- 29.  Obtener el nombre, el país y la fecha de botadura de todos los barcos que participaron en la
--      batalla de TENERIFE.

            SELECT B.NOMBRE, B.PAIS, B.FECHABOTADURA
            FROM BARCOS B
            JOIN RESULTADOS R ON (B.CODBARCO = R.CODBARCO)
            JOIN BATALLAS BAT ON (R.CODBATALLA = BAT.CODBATALLA)
            WHERE BAT.NOMBRE = 'TENERIFE';
            
-- 30.  Obtener las batallas en las que participaron barcos de la clase FRAGATA.

            SELECT BAT.*
            FROM BARCOS B
            JOIN RESULTADOS R ON (B.CODBARCO = R.CODBARCO)
            JOIN BATALLAS BAT ON (R.CODBATALLA = BAT.CODBATALLA)
            JOIN TIPOS_BARCO TP ON (TP.CODTIPO = B.CODTIPO)
            WHERE TP.DESCRIPCION = 'FRAGATA';
            
-- 31.  Obtener los barcos con desplazamiento superior a 3000 toneladas.

            SELECT B.*
            FROM BARCOS B
            JOIN TIPOS_BARCO TP ON (TP.CODTIPO = B.CODTIPO)
            WHERE TP.DESPLAZAMIENTO >= 3000;
            
-- 32.  Obtener el número de barcos de cada tipo que existen en nuestra base de datos.

            SELECT CODTIPO, COUNT(CODTIPO)
            FROM BARCOS
            GROUP BY CODTIPO;
            
-- 33.  Obtener el número de tipos de barcos que existen en nuestra base de datos.

            SELECT 'Hay en total ' || COUNT(CODTIPO) || ' tipos de barco en la BBDD'
            FROM TIPOS_BARCO;
            
-- 34.  Obtener para cada país la fecha de botadura de barco más baja y la más alta

            SELECT PAIS, MIN(FECHABOTADURA), MAX(FECHABOTADURA)
            FROM BARCOS
            GROUP BY PAIS;
            
-- 35.  Obtener la fecha en la que se botó el barco más antiguo de nuestra base de datos.

            SELECT MIN(FECHABOTADURA)
            FROM BARCOS;
            
-- 36.  Obtener el número de barcos de cada tipo que existen clasificados por país y descripción de
--      tipo.
            
            SELECT B.PAIS, TP.DESCRIPCION, COUNT(*)
            FROM BARCOS B
            JOIN TIPOS_BARCO TP ON (TP.CODTIPO = B.CODTIPO)
            GROUP BY PAIS, DESCRIPCION;
            
-- 37.  Obtener un listado con el código de batalla, nombre de la batalla y el número de barcos que
--      participaron en ella
            
            SELECT B.CODBATALLA, COUNT(R.CODBARCO)
            FROM BATALLAS B
            JOIN RESULTADOS R ON (B.CODBATALLA = R.CODBATALLA)
            GROUP BY B.CODBATALLA;

-- 38.  Obtener los barcos que resultaron dañados en al menos dos batallas.

            SELECT B.CODBARCO, COUNT(B.CODBARCO)
            FROM BARCOS B 
            JOIN RESULTADOS R ON (R.CODBARCO = B.CODBARCO)
            WHERE R.PCTPERDIDAS > 0
            GROUP BY B.CODBARCO
            HAVING COUNT(B.CODBARCO) >1;
            
-- 39.  Obtener las batallas en las que participaron al menos tres barcos del mismo país.

            SELECT DISTINCT CODBATALLA
            FROM BATALLAS 
            JOIN RESULTADOS USING (CODBATALLA)
            JOIN BARCOS USING (CODBARCO)
            GROUP BY CODBATALLA, PAIS
            HAVING COUNT(CODBARCO) >= 3;
            
-- 40.  Obtener los nombres de las clases de barcos tales que al menos un barco de la clase se hundió
--      en una batalla
            
            SELECT TP.DESCRIPCION
            FROM TIPOS_BARCO TP
            JOIN BARCOS B ON (B.CODTIPO = TP.CODTIPO)
            JOIN RESULTADOS R ON (R.CODBARCO = B.CODBARCO)
            WHERE R.PCTPERDIDAS = 1
            GROUP BY TP.CODTIPO, TP.DESCRIPCION
            
-- 41.  
            