DROP TABLE categorias cascade constraints;
DROP TABLE proveedores cascade constraints;
DROP TABLE productos cascade constraints;
DROP TABLE facturas cascade constraints;
DROP TABLE ventas cascade constraints;
DROP TABLE linea_ventas cascade constraints;
CREATE TABLE categorias (
id_categoria NUMBER(8) NOT NULL PRIMARY KEY,
nombre VARCHAR2(40) NOT NULL,
descripcion VARCHAR2(250)
);
insert into categorias
values (1, 'Informática', 'Componentes de hardware');
insert into categorias
values (2, 'Papelería', 'Consumibles de papelería');
CREATE TABLE proveedores (
id_proveedores NUMBER(8) NOT NULL PRIMARY KEY,
nombre VARCHAR2(40) NOT NULL,
ciudad VARCHAR2(100),
email VARCHAR2(100) NOT NULL
);
insert into proveedores
values (1, 'Lopez S.L.', 'Huelva', 'lopezsl@gmail.com');
insert into proveedores
values (2, 'PapelSE S.L.', 'Sevilla', 'papelse@gmail.com');
insert into proveedores
values (3, 'Ferretería Carmen', NULL , 'fercarm@gmail.com');
CREATE TABLE productos (
id_producto NUMBER(8) NOT NULL PRIMARY KEY,
nombre VARCHAR2(40) NOT NULL,
descripcion VARCHAR2(250),
pvp NUMBER(8,2),
fecha_alta DATE,
stock NUMBER(8,2) DEFAULT 0 NOT NULL ,
id_categoria NUMBER(8) REFERENCES categorias NOT NULL,
id_proveedor NUMBER(8) REFERENCES proveedores
);
insert into productos
values (1, '100 A4', 'Papel A4', 3.5, TO_DATE('01/01/2023', 'MM/DD/YYYY'), 10, 2, 2);
insert into productos
values (2, 'Caja L45', 'Caja Mini', 29, TO_DATE('01/01/2021', 'MM/DD/YYYY'), 20, 1, 1);
CREATE TABLE facturas(
id_factura NUMBER(10) NOT NULL PRIMARY KEY,
fecha_factura DATE NOT NULL,
ident_fiscal VARCHAR2(12) NOT NULL,
nombre_cliente VARCHAR2(100) NOT NULL,
direccion VARCHAR2(100) NOT NULL,
importe NUMBER(10,2)
);
insert into facturas
values (1, TO_DATE('01/10/2023', 'MM/DD/YYYY'), '1234567Y', 'Junta Andalucía' , 'Zafra 1', 1000);
CREATE TABLE ventas(
id_venta NUMBER(8) NOT NULL PRIMARY KEY,
fecha_venta DATE,
total NUMBER(10,2),
id_factura NUMBER(10) REFERENCES facturas
);
insert into ventas values (1, TO_DATE('01/10/2023', 'MM/DD/YYYY'), 1000, 1);
insert into ventas values (2, TO_DATE('01/11/2023', 'MM/DD/YYYY'), 350, NULL);
CREATE TABLE linea_ventas(
id_venta NUMBER(8) REFERENCES ventas,
id_producto NUMBER(8) REFERENCES productos,
pvp NUMBER(10,2),
cantidad NUMBER(8),
PRIMARY KEY (id_venta, id_producto)
);
insert into linea_ventas values (1, 2, 40, 10);
insert into linea_ventas values (1, 1, 8, 75);
insert into linea_ventas values (2, 1, 3.5, 100);
