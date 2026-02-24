--CURSOR

--what is cursor:
Cursor is defined as a private work area where the SQL statement (select & DML) is executed.


set serveroutput on;
clear screen;
declare
v_emp_salary hr.employees.salary%type;
begin
select salary into v_emp_salary from employees where employee_id = 220;
dbms_output.put_line('The Salary of employee: '||v_emp_salary);

--Error it will give error if no record found
--So we will use exception
---------------------------------------------------------------------------------------------

--Select statement in PLSQL Block

set serveroutput on;
clear screen;
declare
v_emp_salary hr.employees.salary%type;
begin
select salary into v_emp_salary from employees where employee_id = 220;
dbms_output.put_line('The Salary of employee: '||v_emp_salary);
exception
when no_data_found THEN
dbms_output.put_line('No Data found for this employee');
when too_many_rows THEN
dbms_output.put_line('Many rows are returned from base table');
end;


set serveroutput on;
clear screen;
declare
v_emp_salary hr.employees.salary%type;
begin
select salary into v_emp_salary from employees;
dbms_output.put_line('The Salary of employee: '||v_emp_salary);
exception
when no_data_found THEN
dbms_output.put_line('No Data found for this employee');
when too_many_rows THEN
dbms_output.put_line('Many rows are returned from base table');
end;



set SERVEROUTPUT ON
DECLARE
v_salary employees.salary%type;  --scalar Variable
begin
select salary into v_salary from employees where employee_id =100;
dbms_output.put_line('The Salary of employee: '||v_salary);
end;

--instead of using scaler variable.
--------------------------------------------------------------------------------------------

--Execute in ADMIN schema
select * from v$open_cursor where user_name = 'HR';

--How many cursor we can open in a session?
select * from v$parameter where name = 'open_cursors';



--To get all values from base table we can go for 2 methods:

1.Composite Variable
2.Cursor

--1.Composite Variable:
========================

set SERVEROUTPUT ON 
declare
type nt_salary_type is table of number(10);
nt_salary nt_salary_type := nt_salary_type()

begin 
select salary bulk collect into nt_salary from employees;

for i in nt_salary.first..nt_salary.LAST
LOOP
dbms_output.put_line(nt_salary(i));
end loop;
end;
--------------------------------------------------------------------------------------------

--1.Cursor:
========================

Cursor is defined as a work area where the sql statement is executed.

1.DECLARE :Defining the private work area.
2.OPEN	  :Query is going to execute and fill the data	
3.FETCH	  :Fetch value to local variable	
4.CLOSE	  :Close the Cursor when Cursor is empty.	


Type of cursor.
========================
-IMPLICIT CURSOR
-EXPLICIT CURSOR


1.IMPLICIT CURSOR
-These are created by default when DML Statements like Insert, Update and Delete statements are executed.

-Implicit cursor is a session cursor that is created and managed by oracle. Oracle opens an IMPLICIT Cursor everytime you run a DML or select statement.

-As a user we do not have a control on implicit cursor, but we can get information from its attributes.


Cursor Attributes.
========================
cursor_name%isopen
cursor_name%found
cursor_name%notfound
cursor_name%rowcount


--%FOUND Attribute
A cursor attribute that can be appended to the name of a cursor or cursor variable. Before the first fetch from an open cursor, cursor_name%found returns NULL. Afterward, it returns TRUE if the last fetch returned a row, or FALSE if the last fetch failed to return a row.

--%ISOPEN Attribute 
A cursor attribute that can be appended to the name of a cursor or cursor variable. If a cursor is open, cursor_name%isopen returns TRUE; Otherwise, it returns FALSE.

--NOTFOUND Attribute 
A cursor attribute that can be appended to the name of a cursor or cursor variable. Before the first fetch from an open cursor, cursor_name%notfound returns NULL. Therefare, it returns FALSE if the last fetch returned a row, or TRUE if the fetch failed to return a row.

--ROWCOUNT Attribute 
A Cursor attribute that can be appended to the name of a cursor or cursor variable. When a cursor is opened, %rowcount is zeroed. Before the first fetch, cursor_name%rowcount returns 0. Thereafter, it returns the number of rows fetched so far. The number is incremental if the latest fetch returned a row.
 

 


eg:-
begin
	update customer set mobile_no = '+91-'||mobile_no where cust_id = &cust_id;
if sql%notfound THEN
	dbms_output.put_line('No Rows are updated');
ELSE
	dbms_output.put_line(sql%rowcount||'- rows updated');
end if;
end;
/


-EXPLICIT CURSOR
explicit cursor is a user defined cursor.

1) Declare the Cursor.
2) Open the cursor.
3) Fetch the cursor.
4) Close the Cursor.


--How to declare cursor.
======================== 

CURSOR cursor_name
IS
	Select_statement;
	
cursor c1   --c1 is cursor variable name
is
 select emp_name from employees;
 
 
2) c1

3) fetch cursor_name into variable1,variable2

4) close
-------------------------------------------------------------------------------

--eg 1
declare
vemp_salary employees.salary%type;
cursor c1 is select salary from employees;  --Cursor declaration

begin 

open c1;									--open cursor

fetch c1 into vemp_salary;					--fetch value form the cursor pointer
dbms_output.put_line(vemp_salary);
fetch c1 into vemp_salary;
dbms_output.put_line(vemp_salary);
fetch c1 into vemp_salary;
dbms_output.put_line(vemp_salary);

close c1;									--close cursor
end;

---------------------------------------------------------------------------

--eg 2
set serveroutput ON;

declare
vchm_host champion.host%type;
cursor c1 is select host from champion;     --Cursor declaration

begin 

open c1;									--open cursor

fetch c1 into vchm_host;					--fetch value form the cursor pointer
dbms_output.put_line(vchm_host);
fetch c1 into vchm_host;
dbms_output.put_line(vchm_host);
fetch c1 into vchm_host;
dbms_output.put_line(vchm_host);

close c1;									--close cursor
end;

---------------------------------------------------------------------------

--eg 3
set serveroutput ON;

declare

vchmp_vpots champion.player_of_the_series%type;
vchmp_vhrs	champion.highest_run_scorer%type;
vchmp_vhwt	champion.highest_wicket_taker%type;

cursor c1 is select player_of_the_series,highest_run_scorer,highest_wicket_taker from champion;
begin

open c1;
	loop
	fetch c1 into vchmp_vpots,vchmp_vhrs,vchmp_vhwt;
	exit when c1%notfound;
		dbms_output.put_line(vchmp_vpots||'-'||vchmp_vhrs||'-'||vchmp_vhwt);
	end loop;
close c1;
end;

---------------------------------------------------------------------------

--eg 4

set serveroutput ON;

declare

vchmp_vpots champion.player_of_the_series%type;

cursor c1 is select player_of_the_series from champion;
begin

open c1;
	loop
	fetch c1 into vchmp_vpots;
	exit when c1%notfound;
		dbms_output.put_line(vchmp_vpots);
	end loop;
    
        dbms_output.put_line('------------------------------------**********************------------------------------------');
        dbms_output.put_line('Total no. of records fetched in base table: ' || c1 %rowcount);
close c1;
end;



--eg 5
--The following PL/SQL BLOCK uses %ROWCOUNT to fetch the names and salaries of the five highest-paid employees:

DECLARE	
	cursor c1 is
	select player_name,highest_score from batsman_data_t20i order by highest_score desc;
	v_pn batsman_data_t20i.player_name%TYPE;
	v_hs batsman_data_t20i.highest_score%TYPE;
begin
	open c1;
	loop	
		fetch c1 into v_pn,v_hs;
		exit when (c1%ROWCOUNT > 5) or (c1%NOTFOUND);
		dbms_output.put_line(v_pn || ' - ' || v_hs);
		
	end loop;
	close c1;
end;



---------------------------------------------------------------------------

CURSOR FOR LOOP:
Syntax:

FOR record_index in cursor_name
loop
	{...statements...}
END LOOP;	

------------------------LOOP_in_CURSOR_EXAMPLE-----------------------------
--eg 1

DECLARE
  v_pots champion.player_of_the_series%TYPE;
  v_hrs  champion.highest_run_scorer%TYPE;

  CURSOR c1 IS 
    SELECT player_of_the_series, highest_run_scorer 
    FROM champion;

BEGIN
  OPEN c1;
  LOOP
    FETCH c1 INTO v_pots, v_hrs;
    EXIT WHEN c1%NOTFOUND;
    dbms_output.put_line(v_pots || ' - ' || v_hrs);
  END LOOP;
  CLOSE c1;
END;
/

---------------------------------------------------------------------------------------------------------------
--eg 2

DECLARE 

CURSOR C1 IS SELECT player_name, highest_score FROM batsman_data_t20i;

BEGIN 
	for rec in c1  		--rec composite data type
	loop
		dbms_output.put_line(rec.player_name||rec.highest_score);
	end loop;
end;

----------------------------------------------------------------------------------------------------------------------------
--eg 3

DECLARE 

CURSOR C1 IS SELECT player_name, highest_score FROM batsman_data_t20i;

BEGIN 
	for rec in c1  		--rec is composite data type
	loop
		dbms_output.put_line('Player_Name: '||rec.player_name||'  -  '||'Highest_Score: '||rec.highest_score);
	end loop;
end;

----------------------------------------------------------------------------------------------------------------------------
--eg 4
--CURSOR WITH PARAMETERS:

declare
v_Pname batsman_data_t20i.PLAYER_NAME%TYPE;
v_Hscr batsman_data_t20i.HIGHEST_SCORE%TYPE;

cursor c_countryIND is select PLAYER_NAME,HIGHEST_SCORE from batsman_data_t20i where COUNTRY = 'India';
cursor c_countryPAK is select PLAYER_NAME,HIGHEST_SCORE from batsman_data_t20i where COUNTRY = 'Pakistan'; 

begin
	open c_countryIND;
     dbms_output.put_line('-----------INDIA_DATA-----------');
		loop
			fetch c_countryIND into v_Pname,v_Hscr;
			exit when c_countryIND%notfound;
			dbms_output.put_line(v_Pname||v_Hscr);
		end loop;
	close c_countryIND;
	
	open c_countryPAK;
     dbms_output.put_line('-----------PAKISTAN_DATA-----------');
		loop
			fetch c_countryPAK into v_Pname,v_Hscr;
			exit when c_countryPAK%notfound;
			dbms_output.put_line(v_Pname||v_Hscr);
		end loop;
	close c_countryPAK;
end;

-----------------------------------------------------------------------------
--Use of cursor FOR loops without manually opening, fetching, and closing:

BEGIN
    FOR rec IN (SELECT PLAYER_NAME, HIGHEST_SCORE FROM batsman_data_t20i WHERE COUNTRY = 'India') LOOP
        dbms_output.put_line('IND - ' || rec.PLAYER_NAME || ' - ' || rec.HIGHEST_SCORE);
    END LOOP;

    FOR rec IN (SELECT PLAYER_NAME, HIGHEST_SCORE FROM batsman_data_t20i WHERE COUNTRY = 'Pakistan') LOOP
        dbms_output.put_line('PAK - ' || rec.PLAYER_NAME || ' - ' || rec.HIGHEST_SCORE);
    END LOOP;
END;
-----------------------------------------------------------------------------

Declare 
cursor c1(prm_dept_no number) is select salary from employees where department_id = prm_dept_no;
v_salary number (10);
begin

open c1(30);
dbms_output.put_line('----This is the data for department_id 30----')
loop
fetch c1 into v_salary;
exit when c1%notfound;
dbms_output.put_line(v_salary);
end loop;
close c1;

open c1(60);
dbms_output.put_line('----This is the data for department_id 60----')
loop
fetch c1 into v_salary;
exit when c1%notfound;
dbms_output.put_line(v_salary);
end loop;
close c1;

end;


----------------------------------------------------------------------------------------------------------------------------
--eg 5

declare
    cursor c1(no number) is select * from employees
    where department_id = no;
    tmp employees%rowtype;
begin
    for tmp IN c1(30) loop
    dbms_output.put_line('EMP_no:           '||tmp.employee_id);
    dbms_output.put_line('EMP_name:      '||tmp.first_name);
    dbms_output.put_line('EMP_Dept:       '||tmp.department_id);
    dbms_output.put_line('EMP_Salary:      '||tmp.salary);
    dbms_output.put_line('  ');
    END Loop;
 END;  



--===========================================================================================================================

--REF CURSOR

A REF Cursor is a datatype that holds a cursor value in the same way that a VARCHAR2 variable will hold a string value.

A REF Cursor can be opened on the server and passed to the client as a unit rather than fetching one row at a time. One can use a Ref Cursor as target of an assignment, and it can be passed as parameter to other program units.

--Ref Cursors are opened with an 'OPEN FOR' statement. In most other ways they behave similar to normal cursors.

A REF CURSOR is a PL/SQL data type whose value is the memory address of a query work area on the database. In essence, a REF CURSOR is a pointer or a handle to a result set on the database. REF CURSORs are represented through the OracleRefCursor ODP.NET class.

A ref cursor is a variable, defined as a cursor type, which will point to, or reference a cursor result. The advantage that a ref cursor has over a plain cursor is that is can be passed as a variable to a procedure or a function. The REF CURSOR can be assigned to other REF CURSOR variables

This is a powerful capability in that the cursor can be opened, then passed to another block for processing, then returned to the original block to be closed. The cursor variable can also be returned by a function and assigned to another variable. The REF CURSOR variable is not a cursor, but a variable that points to a cursor. Before assigning a cursor variable, a cursor type must be defined.

To declare a cursor variable, we can use the REF CURSOR is the data type.


--What is the syntax for Declaring Ref Cursor?

DECLARE
  TYPE [cursor_variable_name] IS REF CURSOR [RETURN (return_type)];

PL/SQL has two forms of REF CURSOR types:

1. Strong typed REF CURSOR -- Any Ref Cursor which has a fixed return type is called a Strong Ref Cursor.
2. Weak typed REF CURSOR -- weak ref cursors are those which do not have any return type.

The following shows an example of a strong REF CURSOR.

DECLARE
  TYPE customer_t IS REF CURSOR RETURN customer%ROWTYPE;
  c_customer customer_t;

This form of cursor variable called strong typed REF CURSOR because the cursor variable is always associated with a specific record structure, or type

And here is an example of a weak typed REF CURSOR declaration that is not associated with any specific structure.


DECLARE
  TYPE customer_t IS REF CURSOR;
  c_customer customer_t;

Since weak Ref Cursors do not have any fixed return type thus they are open to all SELECT statements. And this makes them one of the most used Ref Cursors in PL/SQL.

--Example

Declare
cursor c1_emp is select salary from employees;
cursor c2_dept is select department_name from departments;
v_salary number(10);
v_department_name varchar2(100);
begin
open c1_emp;
dbms_output.put_line('-----This is the data for Employees table-----');
loop
  fetch c1_emp into v_salary;
  exit when c1_emp%notfound;
  dbms_output.put_line(v_salary);
end loop;
close c1_emp;
open c2_dept;
dbms_output.put_line('-----This is the data for departments table-----');
loop
  fetch c2_dept into v_department_name;
  exit when c2_dept%notfound;
  dbms_output.put_line(v_department_name);
end loop;


--Eg With REF cursor

declare
type ref_cursor IS REF CURSOR ;
rc_employees_list ref_cursor;
v_first_name varchar2(100);
v_dept_name varchar2(100);
begin
dbms_output.put_line('-- This is Employees details--');
open rc_employees_list for select first_name from employees;
loop
  fetch rc_employees_list into v_first_name;
  exit when rc_employees_list%notfound;
  dbms_output.put_line(v_first_name);
end loop;
close  rc_employees_list;

end;

--==================================================================================================================













