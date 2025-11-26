-- 9. Diseñar un procedimiento que simule un listado de liquidación de los empleados según las siguientes especificaciones:

create or replace procedure liquidar as
	cursor c_emp is
	select first_name,
	       last_name,
	       employee_id,
	       job_id,
	       nvl(
		       salary,0
	       ) salario,
	       nvl(
		       commission_pct,0
	       ) comision,
	       department_name,
	       hire_date
	  from employees
	  left join departments
	using ( department_id )
	 order by first_name,
	          last_name;
	v_trien  number(9) default 0;
	v_comp_r number(9);
	v_total  number(10);
begin
	for vr_emp in c_emp loop
 /* Calcular trienios. Llama a la función trienios
 creada en otro ejercicio*/
		v_trien  := trienios(
		                   vr_emp.hire_date,
		                   sysdate
		           ) * 30;
 /* Calcular complemento de responsabilidad.*/
		select count(*)
		  into v_comp_r
		  from employees
		 where manager_id = vr_emp.employee_id;
		v_comp_r := v_comp_r * 60;

 /* Calcular el total del empleado */
		v_total  := vr_emp.salario * ( 1 + vr_emp.comision ) + v_trien + v_comp_r;
 /* Visualizar datos del empleado */
		dbms_output.put_line('*************************************');
		dbms_output.put_line(' Liquidacion de : '
		                     || vr_emp.first_name
		                     || ' '
		                     || vr_emp.last_name
		                     || ' Dpto: '
		                     || vr_emp.department_name
		                     || ' Oficio: '
		                     || vr_emp.job_id);
		dbms_output.put_line(rpad(
		                         'Salario:',
		                         16
		                     )
		                     || lpad(
		                            to_char(
		                                   vr_emp.salario *(1 + vr_emp.comision),
		                                   '9,999,999'
		                            ),
		                            12
		                        ));
		dbms_output.put_line(rpad(
		                         'Trienios: ',
		                         16
		                     )
		                     || lpad(
		                            to_char(
		                                   v_trien,
		                                   '9,999,999'
		                            ),
		                            12
		                        ));
		dbms_output.put_line('Comp. Respons: '
		                     || lpad(
		                            to_char(
		                                   v_comp_r,
		                                   '9,999,999'
		                            ),
		                            12
		                        ));
		dbms_output.put_line(rpad(
		                         'Comision: ',
		                         16
		                     )
		                     || lpad(
		                            to_char(
		                                   vr_emp.comision,
		                                   '9,999,999'
		                            ),
		                            12
		                        ));
		dbms_output.put_line('------------------');
		dbms_output.put_line(rpad(
		                         ' Total : ',
		                         16
		                     )
		                     || lpad(
		                            to_char(
		                                   v_total,
		                                   '9,999,999'
		                            ),
		                            12
		                        ));
		dbms_output.put_line('**************************************');
	end loop;
end liquidar;