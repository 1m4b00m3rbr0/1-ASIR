--5.    Construir un bloque que convierta una calificación alfabética introducida por teclado
--      la cual puede tomar los siguientes valores: A, B, C, D y E en calificaciones numéricas 4,
--      5, 6, 7 y 8 respectivamente.


SET SERVEROUTPUT ON;

DECLARE

    nota CHAR(1) := '&NOTA';
    
BEGIN

    if nota = 'A' then
    
        DBMS_OUTPUT.PUT_LINE(8);
    
    elsif nota = 'B' then
    
        DBMS_OUTPUT.PUT_LINE(7);
    
    elsif nota = 'C' then
    
        DBMS_OUTPUT.PUT_LINE(6);
    
    elsif nota = 'D' then
    
        DBMS_OUTPUT.PUT_LINE(5);
    
    elsif nota = 'E' then
    
        DBMS_OUTPUT.PUT_LINE(4);
    
    else
    
        DBMS_OUTPUT.PUT_LINE('no lo se');
    
    END IF;
    
END;