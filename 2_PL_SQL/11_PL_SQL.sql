Exception:
==========

Any abnormal condition that interrupts the normal flow of execution of your programs instructions at run time is an exception.

Oracle - Pre defined exception:

User defined exception:

====================================================================================================================
Oracle - Pre defined exception:

	System-defined exceptions are defined and maintained implicitly by the Oracle server.

		1.Named exception

		2.Un-Named exception

1. Named exception:
===================
Each exception will have exception number and description. The exception containing a name which is frequently occurring is called Named exception.

		declare
		v_salary number;
		begin
		--insert into employees_bkp(employee_id) values (100002);
		v_salary := 10000/0;
		end;
		
		ORA-01476: divisor is equal to zero
		ORA-01400: cannot insert NULL into ("HR"."EMPLOYEES_BKP"."LAST_NAME")
	
	
HOW TO HANDLE NAMED EXCEPTION:
==============================
	declare
		v_salary number;
	begin
		--insert into employees_bkp(employee_id) values (100002);
		v_salary := 10000/0;
	
	exception
		when ZERO_DIVIDE then
			dbms_output.put_line('divisor is equal to zero, Operation is not allowed');
		when others then
			dbms_output.put_line('Exception happened, Check the code');
	end;


-- Value error

	declare
		num1 number(2);
	begin
		num1 := 34324;
	
	exception
		when value_error THEN
			dbms_output.put_line('Value error Exception happened, Check the code');
		when others then
			dbms_output.put_line('Exception happened, Check the code');
	end;
		
		

-- Invalid cursor error
		
	declare
		num1 number(2);
		cursor c1 is select salary from employees;
	begin
		--num1:=34324;
		close c1;
	
	exception
		when value_error THEN
			dbms_output.put_line('Value error Exception happened, Check the code');
		when invalid_cursor THEN
			dbms_output.put_line('Invalid cursor error Exception happened, Check the code');
		when others then
			dbms_output.put_line('Exception happened, Check the code');
	end;
		

	
	
2. Un-named exception:		
======================
		
	create table cust (cust_id number(10));
	
	declare
		v_salary number;
	begin
		insert into cust(cust_id) values (949328432423493889);
		v_salary := 10000/0;
	end;

-- un named exception:

	declare
		v_salary number;
	begin
		insert into cust(cust_id) values (949328432423493889);
		v_salary := 10000/0;
	
	exception
		when others then
			dbms_output.put_line('Exception happened, Check the code');
	end;
		

-- to provide name for unnamed exception – PRAGMA EXCEPTION_INIT

	declare
		v_salary number;
		ex_cust_id_value_limit exception;
		PRAGMA EXCEPTION_INIT (ex_cust_id_value_limit, -01438);
	begin
		insert into cust(cust_id) values (949328432423493889);
		v_salary := 10000/0;
	
	exception
		when ex_cust_id_value_limit then
			dbms_output.put_line('Exception happened, and it has been handled');
	end;
	


		
-User defined exception:
	Unlike System-Defined Exception, User-Defined Exceptions are raised explicitly in the body of the PL/SQL block      (more specifically inside the BEGIN-END section) using the RAISE Statement.

	-------------------------------------------------------------------------------
	There are three ways of declaring user-defined exceptions in Oracle Database:

	--By declaring a variable of EXCEPTION type in declaration section.
	--Declare user-defined exception using PRAGMA EXCEPTION_INIT function.
	--RAISE_APPLICATION_ERROR method.
	
	

select * from location;
ORA-00942: table or view does not exist

insert into customer values(1000,'abc');
ORA-00947: not enough values

create table emp_excep
(
    emp_id number(6),
    emp_name varchar2(40)
);

alter table emp_excep add primary key (emp_id);

	CREATE OR REPLACE PROCEDURE add_new_employee
		(employee_id_in IN NUMBER, first_name_in IN VARCHAR2)
	IS
	BEGIN
		INSERT INTO emp_excep (emp_id, emp_name)
		VALUES (employee_id_in, first_name_in);
		commit;
	EXCEPTION
		WHEN DUP_VAL_ON_INDEX THEN
			raise_application_error(-20001,'You are trying to insert a duplicate emp_id.');
		WHEN OTHERS THEN
			raise_application_error(-20002,'An error has occurred inserting an employee.');
	END;
	
	
	exec add_new_employee(1000,'ARUN');	
		
	select * from emp_excep;	
	
	
---------------------------------------------------------------------------------------------------------	
-Raising Exceptions

Exceptions are raised by the database server automatically whenever there is any internal database error, but exceptions can be raised explicitly by the programmer by using the command RAISE	

	DECLARE
		exception_name EXCEPTION;
	BEGIN
		IF condition THEN
			RAISE exception_name;
		END IF;
	EXCEPTION
		WHEN exception_name THEN
			statement;
	END;
	
	
--f	
	create or replace procedure emp_union_exceptn(in_emp_id in number, in_first_name in varchar2)
	is
		invalid_emp_id exception;
	begin
		if (in_emp_id < 100)
		then raise invalid_emp_id;
		else
			insert into hr.emp_union_4 (employee_id, first_name) values (in_emp_id, in_first_name);
		end if;
	exception
		when invalid_emp_id then
			raise_application_error(-20001, 'Please enter the emp id is greater than 100');
	end;
	
	exec emp_union_exceptn(11,'Babu');
	exec emp_union_exceptn(205,'Shankar');
	select * from emp_union_4;
	exec emp_union_exceptn(75,'Kannan');

	
	
------------------------------------------------------------------------------------------------	
SQLCODE, SQLERRM
SQLCODE - Returns the number code of the most recent exception
SQLERRM - Returns the error message of the most recent exception
		
	declare
		v_salary number;
	begin
		--insert into employees_bkp(employee_id) values (100002);
		v_salary := 10000 / 0;
	exception
		when ZERO_DIVIDE then
			dbms_output.put_line('SQLERRM = ' || SQLERRM);
			dbms_output.put_line('SQLCODE = ' || SQLCODE);
		when others then
			dbms_output.put_line('Exception happened, Check the code');
	end;
		
------------------------------------------------------------------------------------------------		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
---------------------------------	
Declare
Begin
    statement1;
    statement2;
    statement3; -- error
    statement4;

exception
    when then
end;
/
---------------------------------	

Exceptions:
Exceptions are of two main types:

-Pre-Defined Exceptions
Named Exceptions
Un-Named Exceptions

-User Defined Exceptions
---------------------------------

