-- 1.   Mostrar un listado de todas las categorías ordenadas de forma descendente por
--      descripción

            SELECT *
            FROM CATEGORIAS
            ORDER BY DESCRIPCION DESC;
            
-- 2.   Mostrar un listado con toda la información de todos los productos ordenados por el campo
--      descripción de categoría. 
        
            SELECT *
            FROM PRODUCTOS P
            JOIN CATEGORIAS C ON (P.ID_CATEGORIA = C.ID_CATEGORIA)
            ORDER BY DESCRIPCION DESC;
            
-- 3.   Mostrar toda la información de los productos cuyo nombre contenga la cadena mar            
            
            SELECT *
            FROM PRODUCTOS
            WHERE NOMBRE LIKE '%mar%';
            
-- 4.   Mostrar toda la información de los productos junto con la información del proveedor que lo
--      suministra tenga el producto proveedor o no.
            
            SELECT *
            FROM PRODUCTOS P
            LEFT JOIN PROVEEDORES PV ON (PV.ID_PROVEEDORES = P.ID_PROVEEDOR);
            
-- 5.   Muestra un listado con el nombre de la categoría y el número de productos que existen para
--      cada una de las categorías. Las categorías con 0 productos también deben aparecer. 
            
            SELECT CAT.ID_CATEGORIA, CAT.NOMBRE, COUNT(PD.ID_PRODUCTO)
            FROM CATEGORIAS CAT
            LEFT JOIN PRODUCTOS PD ON (PD.ID_CATEGORIA = CAT.ID_CATEGORIA)
            GROUP BY CAT.ID_CATEGORIA, CAT.NOMBRE;
            
-- 6.   ¿Cuántos productos existen con el stock a 0?
            
            SELECT *
            FROM PRODUCTOS
            WHERE STOCK = 0;
     
-- 7.   ¿Cuántos proveedores no suministran ningún producto?

            SELECT COUNT(*)
            FROM PROVEEDORES
            WHERE ID_PROVEEDORES NOT IN (
                SELECT DISTINCT ID_PROVEEDOR
                FROM PRODUCTOS);
     
-- 21.  Muestra un listado con el id_producto, nombre y el número de veces que aparece ese
--      producto en una venta
     
            SELECT P.ID_PRODUCTO, P.NOMBRE, COUNT(l.id_producto)
            FROM PRODUCTOS P
            JOIN LINEA_VENTAS L ON (L.ID_PRODUCTO = P.ID_PRODUCTO)
            JOIN VENTAS V ON (V.ID_VENTA = V.ID_VENTA)
            GROUP BY P.ID_PRODUCTO, P.NOMBRE;
     
-- 22.  Elimina las facturas de los clientes cuyo nombre empieza por A.

            DELETE FROM FACTURAS
            WHERE NOMBRE LIKE 'A%';
      
-- 23.  Muestra un listado que muestre el id_venta, fecha_venta y el total de la venta calculándolo
--      como la suma de los productos de pvp y cantidad.
      
            SELECT V.ID_VENTA, V.FECHA_VENTA, SUM(PVP*CANTIDAD) AS total_venta
            FROM VENTAS V
            JOIN LINEA_VENTAS L ON (L.ID_VENTA = V.ID_VENTA)
            GROUP BY V.ID_VENTA, V.FECHA_VENTA;
            
-- 24.  Muestra toda la información de los proveedores ordenada por el campo ciudad de forma
--      ascendente y por el campo nombre de forma descendente.
            
            SELECT *
            FROM PROVEEDORES
            ORDER BY CIUDAD, NOMBRE DESC;
            
-- 25.  Elimina las líneas de venta para las ventas posteriores al 1 de enero de 2024.
            
            DELETE FROM LINEA_VENTAS L
            WHERE EXISTS
                (SELECT *
                FROM VENTAS V
                WHERE L.ID_VENTA = V.ID_VENTA AND FECHA_VENTA > TO_DATE('01/01/2024', 'MM/DD/YYYY'));