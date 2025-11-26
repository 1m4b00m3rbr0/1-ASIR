--1.    Construir un bloque que dados tres números enteros introducidos por teclado calcule
--      y visualice cuál es el número mayor.

SET SERVEROUTPUT ON;

DECLARE

    a NUMBER := &A;
    b NUMBER := &B;
    c NUMBER := &C;
    
BEGIN

    IF a > b AND a > c THEN
    
        DBMS_OUTPUT.PUT_LINE( a || ' es el mayor');
    
    ELSIF b > a AND b > c THEN
    
        DBMS_OUTPUT.PUT_LINE( b || ' es el mayor');
        
    ELSE
    
        DBMS_OUTPUT.PUT_LINE( c || ' es el mayor');
        
    END IF;
    
END;
/