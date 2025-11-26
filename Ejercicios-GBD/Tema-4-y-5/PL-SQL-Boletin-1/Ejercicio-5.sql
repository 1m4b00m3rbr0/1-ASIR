-- 5.   Escribe un procedimiento que reciba dos números y visualice su suma.

CREATE OR REPLACE PROCEDURE
    CAL_SUM (NUM1 IN NUMBER, NUM2 IN NUMBER)
AS
BEGIN
    dbms_output.put_line(num1+num2);
END;

BEGIN
    CAL_SUMA(75, 4);
END;