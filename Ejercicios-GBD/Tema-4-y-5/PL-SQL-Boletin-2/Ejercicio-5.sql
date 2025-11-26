-- 5.   Escribir un programa que muestre un listado jerárquico donde aparecerán los empleados clasificados por su departamento:
--  De cada empleado mostrará el nombre y salario.
--  De cada departamento el número de empleados y la suma de los salarios del departamento.
--  Al final del listado: Número total de empleados y suma de todos los salarios.

create or replace procedure listardept_emp_rc is
	cursor c1 is
	    select department_id, department_name, e.employee_id, e.first_name || ' ' || e.last_name as nombre, e.salary
	    from departments d
	    left join employees e using ( department_id )
	    order by department_id, department_name;
	reg c1%rowtype;
	dep_aux departments.department_id%type; --detecta cambio departamento
	cont_emple pls_integer;
	sum_sal_dep number(10, 2);
	tot_emple pls_integer:= 0;
	tot_sal number(12, 2):= 0;
begin
	open c1;
	fetch c1 into reg;
	while c1%found loop
 --Empiezo a listar un departamento
		dep_aux:= reg.department_id;
		cont_emple:= 0;
		sum_sal_dep:= 0;
		dbms_output.put_line('Departamento: ' || reg.department_id || ' ' || reg.department_name);
		while
			dep_aux = reg.department_id
			and c1%found
		loop
 --Por si era un departamento sin empleados
			if not reg.employee_id is null then
/* Líneas de detalle */
				dbms_output.put_line(' ' || rpad( reg.nombre, 20) || ' * ' || lpad(to_char(reg.salary, '9,999,999'), 12 ));
/* Incrementar y acumular */
				cont_emple:= cont_emple + 1;
				sum_sal_dep:= sum_sal_dep + reg.salary;
			end if;
			fetch c1 into reg;
		end loop;
		dbms_output.put_line('*** Departamento: ' || dep_aux || ' Num. Empleados: ' || cont_emple || ' Sum. Salarios: ' || sum_sal_dep);
		tot_emple:= tot_emple + cont_emple;
		tot_sal:= tot_sal + sum_sal_dep;
		cont_emple:= 0;
		sum_sal_dep:= 0;
	end loop;
	close c1;
 /* Escribir totales informe */
	dbms_output.put_line(' ****** NUMERO TOTAL EMPLEADOS: ' || tot_emple || ' TOTAL SALARIOS: ' || tot_sal);
end;

set serveroutput on;

exec listardept_emp_rc;