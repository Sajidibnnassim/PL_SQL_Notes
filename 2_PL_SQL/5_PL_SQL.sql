--STORED PROCEDURE

A stored procedure in PL/SQL is a named set of PL/SQL statements stored inside the database designed to perform a specific action or task. It acts like a subprogram that can accept parameters, execute SQL and procedural logic, and may or may not return values. Stored procedures help modularize code, improve performance, enhance code reusability, and maintain data consistency by encapsulating complex processing steps into a single callable unit within the database.

--------------------------------------------------------------------------------------------------------------------------------
--Named Blocks in PL/SQL...

Stored Procedure: A compiled group of PL/SQL statements that perform a specific task and can be invoked by name to execute business logic or perform operations like data manipulation.

Function: Similar to a procedure, a function also contains PL/SQL code but must return a single value and can be used within SQL expressions.

Packages: Collections of related procedures, functions, variables, and cursors grouped together to encapsulate and organize reusable code.

Triggers: Special named blocks that automatically execute in response to specific events on a table or view (such as insert, update, or delete operations).

Each of these block types plays a vital role in promoting modularity, reusability, and maintainability in PL/SQL applications.
--------------------------------------------------------------------------------------------------------------------------------

A procedure in PL/SQL is a precompiled object that is compiled once and can be executed multiple times, providing significant reusability. Procedures are explicitly executed by users and are used to encapsulate logic and operations.

--Types of Procedures
--Static Procedure

Does not contain any arguments.

Always displays the same output each time it executes.

Dynamic Procedure

Accepts arguments (variables), allowing the output or behavior to change based on the values passed.

--Structure of Procedures
A procedure consists of two parts:

--Procedure spec: Defines the procedure's name and parameters.

--Procedure body: Contains the actual logic and statements to be executed.

--------------------------------------------------------------------------------------------------------------------------------



--Explanation:

CREATE OR REPLACE PROCEDURE defines the procedure.

procedure_name is the name of the procedure.

(parameter_name IN datatype) is an optional parameter list.

The IS keyword begins the declaration section.

The BEGIN ... END block contains PL/SQL code to execute.

The procedure can be called multiple times after compilation.



Parameter:
==========

IN    - Passing a value to the procedure
OUT   - Getting a value from the procedure
INOUT - Passing a value to the procedure and getting an updated value from the procedure
========================================

-------------------------------------------------------------------------------------------------

--Eg 1

CREATE PROCEDURE greetings
AS
BEGIN
    dbms_output.put_line('Welcome to PLSQL Session!');
END;

exec greetings;

----------------------------------
drop procedure greetings;

begin
greetings;
end;

-------------------------------------------------------------------------------------------------
--Eg 2

--DO not try to execute both create and Exec together

CREATE OR REPLACE PROCEDURE greetings(p_name IN varchar2)
AS
BEGIN
    dbms_output.put_line('Hello ' || p_name);
END;

exec greetings('NIC IT Academy');

-------------------------------------------------------------------------------------------------
--Eg 3
--we need to declare the x 
CREATE OR REPLACE PROCEDURE total1(N1 IN number, N2 IN number, total OUT number)
AS
BEGIN
    total := N1 + N2;
END;

-- Anonymous PL/SQL block to call the procedure
declare
    x number;
begin
    total1(7, 8, x);
    dbms_output.put_line('Total: ' || x);
end;

---------------------------------------------------------------
CREATE OR REPLACE PROCEDURE total1(N1 IN number, N2 IN number)
AS
    total1 number;
BEGIN
    total1 := N1 + N2;
    dbms_output.put_line('Total: ' || total1);
END;

exec total1(41, 57);


-------------------------------------------------------------------------------------------------
--Eg 4

create or replace procedure INOUT_Multiplication(x IN OUT number)
as
begin
    x := x * 5;
end;

declare
    x number;
begin
    x := 6;
    INOUT_Multiplication(x);
    dbms_output.put_line('multiplication: ' || x);
end;

-------------------------------------------------------------------------------------------------
--Eg 5

--in_emp_id  is employee ID

select * from employees where employee_id = 168;

create or replace procedure total_salary(in_emp_id in number)
is
v_salary number(10);
begin
select salary+(salary*nvl(commission_pct,0)) into v_salary from
employees where employee_id=in_emp_id;
dbms_output.put_line('The Total salary of employee '||in_emp_id||' is : '||v_salary);
end;

exec total_salary(168);


-------------------------------------------------------------------------------------------------
--Eg 6

create or replace procedure proc1
(
  emp_no in number,
  temp out employees%rowtype
)
is
begin
  select * into temp from employees where employee_id = emp_no;
end;



declare
  emp_no number;
  temp employees%rowtype;
begin
  emp_no := 105;
  proc1(emp_no, temp);
  dbms_output.put_line('The employee details: ' || temp.employee_id);
  dbms_output.put_line('The employee details: ' || temp.first_name);
  dbms_output.put_line('The employee details: ' || temp.salary);
end;

-------------------------------------------------------------------------------------------------
select * from all_procedures;
select * from all_procedures where owner = 'HR';
select text from all_sources;

--Eg 7
-- Procedure with Cursor:
create or replace PROCEDURE get_employees
AS
    emp_first_name employees.first_name%type;
    emp_salary employees.salary%TYPE;
    CURSOR c1 IS
        SELECT first_name, salary FROM employees WHERE rownum <= 3;
BEGIN
    open c1;
    LOOP
        FETCH c1 INTO emp_first_name, emp_salary;
        EXIT WHEN c1%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(emp_first_name);
		DBMS_OUTPUT.PUT_LINE(emp_salary);
    END LOOP;
    close c1;
end;

exec get_employees;