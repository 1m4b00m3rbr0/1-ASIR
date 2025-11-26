-- 15. 	Representar los numeros enteros que hay entre dos numeros enteros que se
--		introducen por teclado. De los dos numeros tecleados, no se sabe cual es el mayor y
--		cual es el menor. 

SET SERVEROUTPUT ON;

DECLARE

	A NUMBER := &A;
	B NUMBER := &B;
	MENOR NUMBER;
	MAYOR NUMBER;

BEGIN

	IF A < B THEN

		MENOR := A;
		MAYOR := B;

	ELSE

		MENOR := B;
		MAYOR := A;	

	END IF;

	FOR I IN MENOR..MAYOR LOOP

		DBMS_OUTPUT.PUT( I || ', ' );

	END LOOP;

	DBMS_OUTPUT.PUT_LINE( ' ' );

END;