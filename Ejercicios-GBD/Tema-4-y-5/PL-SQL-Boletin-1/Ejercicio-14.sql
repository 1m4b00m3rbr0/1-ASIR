-- 14. Visualiza todos los procedimientos y funciones del usuario almacenados en la base de datos y su situación (valid o invalid). Puedes usar la vista USER_OBJECTS.

SELECT OBJECT_NAME, OBJECT_TYPE, STATUS FROM USER_OBJECTS
WHERE OBJECT_TYPE IN ('PROCEDURE','FUNCTION');