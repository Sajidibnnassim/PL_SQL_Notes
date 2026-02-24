--PACKAGES

Package Specifications
Decalare the variables, Funct, Proc

Package Body
Functions
Procedures
Cursor
Exceptions

-----------------------------------------------------------------------------------------------------------

PL/SQL Packages: Overview

PL/SQL packages:

Group logically related components:
- PL/SQL types
- Variables, data structures, and exceptions
- Subprograms: Procedures and functions

Consist of two parts:
- A specification
- A body

Enable the Oracle server to read multiple objects into memory at once..

-----------------------------------------------------------------------------------------------------------

Components of a PL/SQL Package

Package specification (Public):
variable
Procedure A declaration;

Package body (Private):
variable
Procedure B definition ...
Procedure A definition
- variable
- BEGIN
...
- END;

-----------------------------------------------------------------------------------------------------------

--Creating the Package Specification
Syntax:

CREATE [OR REPLACE] PACKAGE package_name IS | AS
public type and variable declarations
subprogram specifications
END [package_name];

the package specification.

Variables declared in the package specification are initialized to NULL by default.

All the constructs declared in a package specification are visible to users who are granted privileges on the package.

-----------------------------------------------------------------------------------------------------------

--Example of Package Specification:
comm_pkg

CREATE OR REPLACE PACKAGE comm_pkg IS
std_comm NUMBER := 0.10; --initialized to 0.10
PROCEDURE reset_comm(new_comm NUMBER);
END comm_pkg;
/

STD_COMM is a global variable initialized to 0.10.

RESET_COMM is a public procedure used to reset the standard commission based on some business rules. It is implemented in the package body.

-----------------------------------------------------------------------------------------------------------

--Creating the Package Body
Syntax:

CREATE [OR REPLACE] PACKAGE BODY package_name IS|AS
private type and variable declarations
subprogram bodies
[BEGIN initialization statements]
END [package_name];

The OR REPLACE option drops and re-creates the package body.

Identifiers defined in the package body are private and not visible outside the package body.

All private constructs must be declared before they are referenced.

Public constructs are visible to the package body.


-----------------------------------------------------------------------------------------------------------

--Example of Package Body: comm_pkg

CREATE OR REPLACE PACKAGE BODY comm_pkg IS
FUNCTION validate(comm NUMBER) RETURN BOOLEAN IS
max_comm employees.commission_pct%type;
BEGIN
SELECT MAX(commission_pct) INTO max_comm
FROM employees;
RETURN (comm BETWEEN 0.0 AND max_comm);
END validate;

PROCEDURE reset_comm (new_comm NUMBER) IS BEGIN
    IF validate(new_comm) THEN
        std_comm := new_comm; -- reset public var
    ELSE
        RAISE_APPLICATION_ERROR(
            -20210, 'Bad Commission');
    END IF;
END reset_comm;
END comm_pkg;

-----------------------------------------------------------------------------------------------------------
--Creating First Package

create or replace package first_package
as
procedure greetings1(p_name IN varchar2);
function hello_function(p_name IN varchar2) return varchar2;
end;


create or replace package body first_package as
PROCEDURE greetings1(p_name IN varchar2)
AS
BEGIN
dbms_output.put_line('Hello'||p_name);
END;

function hello_function(p_name IN varchar2)  
return varchar2  
as  
v_result varchar2(100);  
begin  
    v_result := 'Hello '||p_name;  
    return v_result;  
end hello_function;  
end;

execute FIRST_PACKAGE.GREETINGS1('SAJID');

select  FIRST_PACKAGE.hello_function(' HEY SAJID') from dual;


-----------------------------------------------------------------------------------------------------------

create or replace package first_package
as
procedure greetings1(p_name IN varchar2);
function emp_fun(v_emp_id in number) return number;
end;

create or replace package body first_package as
PROCEDURE greetings1(p_name IN varchar2)
AS
BEGIN
dbms_output.put_line('Hello'||p_name);
END;

function emp_fun(v_emp_id in number)  
return number  
as  
v_salary number(8);  
v_new_sal number(10);  
begin  
    select salary into v_salary from employees where employee_id=v_emp_id;  
    if(v_salary > 10000) then  
        v_new_sal := v_salary + (v_salary * 0.1);  
    else  
        v_new_sal := v_salary + (v_salary * 0.2);  
    end if;  
    return v_new_sal;  
end emp_fun; 
end;

execute FIRST_PACKAGE.GREETINGS1('SAJID');

select employee_id, salary, FIRST_PACKAGE.emp_fun(employee_id) from employees; 

-----------------------------------------------------------------------------------------------------------


CREATE OR REPLACE PACKAGE PKG_OVERLOAD_ADD_NUMBERS
IS
PROCEDURE ADD_NUM(A NUMBER, B NUMBER);
PROCEDURE ADD_NUM(A NUMBER, B NUMBER, C NUMBER);
END;


CREATE OR REPLACE PACKAGE BODY PKG_OVERLOAD_ADD_NUMBERS
IS
	PROCEDURE ADD_NUM(A NUMBER, B NUMBER)
	IS
	BEGIN
		DBMS_OUTPUT.PUT_LINE('Sum of two numbers is:'||to_char(A+B));
	END;

	PROCEDURE ADD_NUM(A NUMBER, B NUMBER, C NUMBER)  
	IS  
	BEGIN  
		DBMS_OUTPUT.PUT_LINE('Sum of three numbers are:'||to_char(A+B+C));  
	END;  

END;

execute PKG_OVERLOAD_ADD_NUMBERS.ADD_NUM(5,6);
execute PKG_OVERLOAD_ADD_NUMBERS.ADD_NUM(5,6,5);
-----------------------------------------------------------------------------------------------------------

-- Forward reference

DECLARE

procedure proc1 is
begin
  dbms_output.put_line('This is procedure 1');
end;

procedure proc2 is
begin
  dbms_output.put_line('This is procedure 2');
end;

begin
  proc1;
end;
----------
begin
  proc2;
end;
-----------------------------------------------------------------------------------------------------------

DECLARE

procedure proc1 is
begin
  proc2;
  dbms_output.put_line('This is procedure 1');
end;

procedure proc2 is
begin
  dbms_output.put_line('This is procedure 2');
end;

begin
  proc1;
end;

-- Will get an error named PLS-00313 proc2 not declared in this scope.
--------------------------------------------------------------------
DECLARE
procedure proc2;
procedure proc1 is
begin
  proc2;
  dbms_output.put_line('This is procedure 1');
end;

procedure proc2 is
begin
  dbms_output.put_line('This is procedure 2');
end;

begin
  proc1;
end;

-----------------------------------------------------------------------------------------------------------

example 2:

Create or replace package body test_package_fdec as

procedure int_proc; -- forward declaration

procedure int_proc2
is
begin
dbms_output.put_line('this is int_proc2');
int_proc;
end int_proc2;

procedure int_proc
is
begin
dbms_output.put_line('this is int_proc2');
int_proc2;
end int_proc;

end test_package_fdec;
/

-----------------------------------------------------------------------------------------------------------
--Advantages of Using Packages

Modularity: Encapsulating related constructs
Easier maintenance: Keeping logically related functionality together
Easier application design: Coding and compiling the specification and body separately

Hiding information:
Only the declarations in the package specification are visible and accessible to applications.
Private constructs in the package body are hidden and inaccessible.
All coding is hidden in the package body.

-----------------------------------------------------------------------------------------------------------

drop table customer;

create table customer (cust_id number(8), cust_name varchar2(30));

insert into customer values (1000, 'Arun');
insert into customer values (1001, 'Sandeep');
insert into customer values (1002, 'John');
insert into customer values (1003, 'Rakesh');

Commit;

select * from customer;



--just like Commit and rollback is required..
------------------------------------------------------------------

create table customer (cust_id number(8), cust_name varchar2(30));

insert into customer values (1000, 'Arun');
savepoint a;

insert into customer values (1001, 'Sandeep');
savepoint b;

insert into customer values (1002, 'John');
savepoint c;

insert into customer values (1003, 'Rakesh');

rollback to b;

select * from customer;


-----------------------------------------------------------------------------------------------------------
--Example 1:
insert into customer values(1000);
insert into customer values(1001);

select * from customer;

begin
for i in 1003..1010 loop
insert into customer values(i);
end loop;
rollback;
end;

----------------------------------
--Example 2:

insert into customer values(1000);
insert into customer values(1001);

select * from customer;

declare
pragma autonomous_transaction;
begin
for i in 1003..1010 loop
insert into customer values(i);
end loop;
commit;
end;

rollback;

select * from customer;

----------------------------------
1000
1001
		child →
		1002
		1003
		1004
		...
		1010
		
-----------------------------------------------------------------------------------------------------------

declare
pragma autonomous_transaction;
begin
for i in 1002..1010 loop
insert into customer values(i);
end loop;
commit;
end;

rollback;

--commit;

select * from customer;

-----------------------------------------------------------------------------------------------------------
drop table customer;

create table customer (cust_id number);

create or replace procedure proc_auto
is
PRAGMA autonomous_transaction;
begin
insert into customer values(1000000);
commit;
end;

exec proc_auto;

select * from customer;

-----------------------------------------------------------------------------------------------------------
create table customer (cust_id number);

create or replace procedure proc_auto
is
PRAGMA autonomous_transaction;
begin
insert into customer values(1000000);
commit;
end;

delete from customer;

exec proc_auto;

select * from customer;

declare
begin
insert into customer values(100001);
proc_auto();
commit;
end;

--If we use it without COMMIT we get this issue..
--ORA-06519 or ORA-06512 active autonomous transaction detected and rolledback.

-----------------------------------------------------------------------------------------------------------

create table test (no1 number(3), no2 number(3));

insert into test values (1,2);

declare
pragma autonomous_transaction;
begin
insert into test values (3,4);
commit;
end;

insert into test values (5,6);

rollback;

-----------------------------------------------------------------------------------------------------------