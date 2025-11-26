-- 8.   Dado el siguiente procedimiento:

        CREATE OR REPLACE PROCEDURE crear_depart (
            v_num_dept departments.department_id%TYPE,
            v_dnombre departments.department_name%TYPE DEFAULT 'PROVISIONAL',
            v_loc departments.location_id%TYPE DEFAULT 1700) IS
        BEGIN
        INSERT INTO departments (department_id, department_name, location_id)
            VALUES (v_num_dept, v_dnombre, v_loc);
        END crear_depart;

--      Indicar cuales de las siguientes llamadas son correctas y cuáles incorrectas, en este último caso escribir la llamada correcta usando la notación posicional (en los casos que se pueda):

crear_depart; -- MAL
crear_depart(50); -- BIEN
crear_depart('COMPRAS'); -- MAL
crear_depart(50,'COMPRAS'); -- BIEN
crear_depart('COMPRAS', 50); -- MAL crear_depart(v_dnombre=>'COMPRAS', v_num_dept =>50);
crear_depart('COMPRAS', 1500); -- MAL
crear_depart(50, 'COMPRAS', 1500); -- BIEN
crear_depart('COMPRAS', 50, 1500); -- MAL crear_depart(v_dnombre=>'COMPRAS', v_num_dept =>50,VLOC=>1500);
crear_depart(1500, ‘COMPRAS’); -- MAL
crear_depart(1500, 50); -- MAL crear_depart(50,VLOC=>1500);