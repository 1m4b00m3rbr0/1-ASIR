-- 4. Realice un procedimiento que, dado un código de empleado, compruebe si tiene un
--		salario mayor o igual que 3000 euros. Si es así actualiza el salario quitándole 200
--		euros e informa de ello en la tabla temp_tabla. Si el salario es inferior a 3000 euros
--		insertar en la tabla temp_tabla el código del empleado y el mensaje: “salario inferior
--		a tres mil euros”. temp_tabla es una tabla creada para el ejercicio y con campo id de
--		empleado y un mensaje de tipo VARCHAR2(100);

SET SERVEROUTPUT ON;

DROP TABLE TEMP_TABLA;
CREATE TABLE TEMP_TABLA (
	P_ID NUMBER(6) PRIMARY KEY,
	MENSAJE VARCHAR2(100)
);

CREATE OR REPLACE PROCEDURE VER_SALARIO (P_ID EMPLOYEES.EMPLOYEE_ID%TYPE)
AS
  SALARIO EMPLOYEES.SALARY%TYPE;
BEGIN
  -- Intenta seleccionar el salario del empleado
  BEGIN
    SELECT SALARY INTO SALARIO
    FROM EMPLOYEES
    WHERE EMPLOYEE_ID = P_ID;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      -- Si no se encuentra el empleado, se sale del procedimiento.
      DBMS_OUTPUT.PUT_LINE('Empleado no encontrado.');
      RETURN;
    WHEN OTHERS THEN
      -- Para cualquier otra excepción, la re-lanza.
      RAISE;
  END;
  
  -- Comprueba si el salario es mayor o igual a 3000
  IF SALARIO >= 3000 THEN
    -- Actualiza el salario
    UPDATE EMPLOYEES SET SALARY = SALARY - 200
    WHERE EMPLOYEE_ID = P_ID;
    -- Inserta un mensaje en temp_tabla
    INSERT INTO TEMP_TABLA (P_ID, MENSAJE) VALUES (P_ID, 'RESTO 200€');
  ELSE
    -- Si el salario es menor a 3000, inserta otro mensaje
    INSERT INTO TEMP_TABLA (P_ID, MENSAJE) VALUES (P_ID, 'SALARIO INFERIOR A 3000€');
  END IF;
  
  -- Confirma las transacciones
  COMMIT;
END;
/

BEGIN
    VER_SALARIO(100);
END;