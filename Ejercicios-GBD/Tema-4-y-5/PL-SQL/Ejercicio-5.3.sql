-- 3.   Construir un bloque que imprima todos los números enteros comprendidos entre 1 y
--      un número introducido por teclado

SET SERVEROUTPUT ON;

declare 

    a number := &a;
    
begin

    for i in 1..a loop
    dbms_output.put_line(i);
    
    end loop;

end;