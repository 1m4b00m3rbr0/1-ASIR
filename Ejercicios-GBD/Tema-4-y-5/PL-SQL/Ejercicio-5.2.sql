--2.    Construir un bloque que dados tres números enteros introducidos por teclado calcule
--      y visualice cuál es el número central.

SET SERVEROUTPUT ON;

DECLARE

    a NUMBER := &A;
    b NUMBER := &B;
    c NUMBER := &C;
    
BEGIN

    IF (a > b AND a < c) 
    or (a < b AND a > c) THEN
    
        DBMS_OUTPUT.PUT_LINE( a || ' es el medio');
    
    ELSIF (b > a AND b < c) 
    or (b < a AND b > c) THEN
    
        DBMS_OUTPUT.PUT_LINE( b || ' es el medio');
    
    ELSE
    
        DBMS_OUTPUT.PUT_LINE( c || ' es el medio');
    
    END IF;
    
END;
/