-- 2.   Obtener la información de los coches ordenada alfabéticamente por nombre de
--      marca.

            SELECT M.NOMBRE, C.*
            FROM COCHES C, MARCAS M
            WHERE M.CODMARCA = C.CODMARCA
            ORDER BY M.NOMBRE;
            
-- 3.   Obtener un listado de los coches vendidos por más de 10000 euros.

            SELECT C.*
            FROM VENTAS V
            JOIN COCHES C ON (C.CODCOCHE = V.CODCOCHE)
            WHERE PVP > 10000;
            
-- 4.   Obtener el total de vehículos distribuidos a cada concesionario.
            
            SELECT CIFC, COUNT(D.CODCOCHE)
            FROM DISTRIBUCION D
            GROUP BY CIFC;
            
-- 5.   Obtener el precio de la venta más cara y el de la venta más barata.

            SELECT MAX(PVP), MIN(PVP)
            FROM VENTAS;
            
-- 6.   Obtener la información de los clientes que han comprado algún coche en algún
--      concesionario de su ciudad de origen.
            
            SELECT DISTINCT C.*
            FROM CLIENTES C
            JOIN VENTAS V ON (V.DNI = C.DNI)
            JOIN CONCESIONARIOS CO ON (CO.CIFC = V.CIFC)
            WHERE C.CIUDAD = CO.CIUDAD;
        
-- 7.   Obtener los códigos de coches que hayan sido adquiridos por un cliente de Sevilla a
--      un concesionario de Sevilla.

            SELECT V.CODCOCHE
            FROM CLIENTES C
            JOIN VENTAS V ON (V.DNI = C.DNI)
            JOIN CONCESIONARIOS CO ON (CO.CIFC = V.CIFC)
            WHERE C.CIUDAD = CO.CIUDAD AND C.CIUDAD = 'SEVILLA';
            
-- 8.   Obtener el DNI de los clientes que han comprado algún coche a un concesionario de
--      Madrid.

            SELECT C.DNI
            FROM CLIENTES C
            JOIN VENTAS V ON (V.DNI = C.DNI)
            JOIN CONCESIONARIOS CO ON (CO.CIFC = V.CIFC)
            WHERE C.CIUDAD = CO.CIUDAD AND C.CIUDAD = 'MADRID';
            
-- 9.   Obtener el nombre y apellido de los clientes cuyo Dni es menor que el del cliente
--      Juan Martín Martín.  

            SELECT NOMBRE, APELLIDOS
            FROM CLIENTES 
            WHERE DNI < (
                SELECT DNI
                FROM CLIENTES
                WHERE NOMBRE = 'JUAN' AND APELLIDOS = 'MARTIN MARTIN');
                
-- 10.  Obtener el nombre y el apellido de los clientes cuyo Dni es menor que el de los
--      clientes de Barcelona.

            SELECT NOMBRE, APELLIDOS
            FROM CLIENTES
            WHERE DNI < ALL (
                SELECT dni 
                FROM CLIENTES
                WHERE ciudad = 'BARCELONA');

-- 11.  Obtener el nombre y los apellidos de los clientes que han comprado como mínimo
--      un coche blanco y otro plata.

            SELECT C.NOMBRE, C.APELLIDOS
            FROM CLIENTES C
            JOIN VENTAS V ON (V.DNI = C.DNI)
            JOIN COCHES CO ON (CO.CODCOCHE = V.CODCOCHE)
            WHERE CO.COLOR = 'BLANCO' OR CO.COLOR = 'PLATA';
            
-- 12.  Obtener el dni de los clientes cuya ciudad sea la última de la lista alfabética de las
--      ciudades donde hay concesionarios.

            SELECT DNI
            FROM CLIENTES 
            WHERE CIUDAD = (
                SELECT MAX(CIUDAD)
                FROM CLIENTES);
                
-- 13.   Obtener el código de los coches vendidos por algún concesionario de Madrid

            SELECT V.CODCOCHE
            FROM VENTAS V
            JOIN CONCESIONARIOS CO ON (CO.CIFC = V.CIFC)
            WHERE CO.CIUDAD = 'MADRID'
            
            