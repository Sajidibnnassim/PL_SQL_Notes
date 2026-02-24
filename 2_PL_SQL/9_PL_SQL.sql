--Use Of 1=2 and 1=1

Create table customer as select * from c_details where 1=2;

select * from customer;

select * from CUSTOMER_BKP;

create table customer as select * from s_customer_scd;

create table customer_bkp as select * from s_customer_scd where 1=1;

insert into customer_bkp select * from s_customer_scd;
----------------------------------------------------------------------

:Oracle Data Types
Oracle Data Types are divided into:

-Scalar Data Types:-

<Number, Int, Float, Double
<CHAR, VARCHAR, VARCHAR2, NCHAR, NVARCHAR
<Date, Timestamp
<BLOB, CLOB
<Boolean


-Composite Data Types:-

-Record

<Type
<%RowType

-Collection

<Varray
<Nested Table
<Associative Array


-----------------------------------------------------------------------------------------------------------------

-- scalar Data types:

declare
v_first_name employees.first_name%type;
v_salary employees.salary%type;
begin
select first_name, salary into v_first_name, v_salary
from employees where employee_id=120;
dbms_output.put_line('The first name is: '||v_first_name);
dbms_output.put_line('The salary is: '||v_salary);
end;

PL/SQL lets you define two kinds of composite data types: collection and record.

A composite data type stores values that have internal components. You can pass entire composite variables to subprograms as parameters, and you can access internal components of composite variables individually. Internal components can be either scalar or composite. You can use scalar components wherever you can use scalar variables. You can use composite components wherever you can use composite variables of the same type.

In a collection, the internal components always have the same data type, and are called elements. You can access each element of a collection variable by its unique index, with this syntax: variable_name(index). To create a collection variable, you either define a collection type and then create a variable of that type or use %TYPE.

In a record, the internal components can have different data types, and are called fields. You can access each field of a record variable by its name, with this syntax: variable_name.field_name. To create a record variable, you either define a RECORD type and then create a variable of that type or use %ROWTYPE or %TYPE.

This content explains the use of scalar and composite data types in PL/SQL, with examples and detailed explanation about collections and records.


Record Type:
============
What is Record Type?

A Record type is a complex data type which allows the programmer to create a new data type with the desired column structure.

It is similar structures in C

It groups one or more column to form a new data type
These columns will have its own name and data type
A Record type can accept the data

Record type simply means a new data type. Once the record type is created, it will be stored as a new data type in the database and the same shall be used to declare a variable in programs.
It will use the keyword ‘TYPE’ to instruct the compiler that it is creating the new data type.
It can be created at “database level” which can be stored as database objects, used all-over the database or it can be created at the “subprogram levels”, which is visible only inside the subprograms.
The database level record type can also be declared for the table columns so that single column can hold the complex data.
The data in these data type can be accessed by referring to their variable_name followed by period operator (.) followed by column_name i.e. <record_type_variable_name>.<column_name>

You can not create a RECORD type at schema level. To define a RECORD type specify its name and define its field.

-----------------------------------------------------------------------------------------------------------------------
Name
DAT-02: Anchor variables to database datatypes using %TYPE and %ROWTYPE.

Synopsis
When you declare a variable using %TYPE or %ROWTYPE, you “anchor” the type of that data to another, previously defined element. If your program variable has the same datatype as (and, as is usually the case, is acting as a container for) a column in a table or view, use %TYPE to define it from that column. If your record has the same structure as a row in a table or view, use %ROWTYPE to define it from that table.
-------------------------------------------------
Example
Here is an example of a “hard-coded” declaration:

DECLARE
    l_title VARCHAR2(100);
-------------------------------------------------	
I pretty clearly want to put a book title into this variable. And I checked the data dictionary and found that the title column is defined VARCHAR2(60). So that declaration seemed pretty safe. Unfortunately, two months later, the DBA expanded the column size to VARCHAR2(200)—and a month after that, my code started getting VALUE_ERROR exceptions. Bad news!

A much better approach is shown in the following declaration section:
DECLARE
    l_title book.title%TYPE;


Benefits
Your code automatically adapts to underlying changes in data structures. Whenever the data structure against which a declaration is anchored changes, the program containing the anchoring is marked INVALID. Upon recompilation, it automatically uses the new form of the data structure.

These declarations are “self-documenting”; a variable declaration tells anyone who reads it what kind of data this variable is supposed to hold.
-----------------------------------------------------------------------------------------------------------------------


declare
v_emp_rec employees%rowtype;
begin
select * into v_emp_rec from employees where employee_id=120;
dbms_output.put_line('The first name is: '||v_emp_rec.first_name);
dbms_output.put_line('The phone_numeber is: '||v_emp_rec.phone_number);
end;

Record: TYPE

declare
type empl_record_type is record (first_name varchar2(30), salary number(8)); --- definition
emp_rec empl_record_type; -- declare
begin
emp_rec.first_name := 'John';
emp_rec.salary := '20000';
dbms_output.put_line(emp_rec.first_name || ' , '||emp_rec.salary);
end;

********************************************

Record: TYPE with constructor:

declare
type emp_rec_type is record (first_name varchar2(30), salary number); --- defintion
emp_rec emp_rec_type := emp_rec_type('John',2000); -- declare
begin
dbms_output.put_line('emp_rec.first_name:='||emp_rec.first_name);
end;



-------------------------------------------------------------------------------------

declare
type emp_rec_type is record (first_name varchar2(20),salary number(8));
emp_rec emp_rec_type;
begin
select first_name, salary into emp_rec from employees where employee_id=120;
dbms_output.put_line('emp_rec.first_name is :='||emp_rec.first_name);
dbms_output.put_line('emp_rec.salary is :='||emp_rec.salary);
end;

declare
type emp_rec_type is record (first_name varchar2(20),salary number(8));
emp_rec emp_rec_type;
begin
select first_name, salary into emp_rec from employees where employee_id=120;
dbms_output.put_line('emp_rec.first_name is :='||emp_rec.first_name||' emp_rec.salary is :='||emp_rec.salary);
end;

declare
type emp_rec_type is record (first_name varchar2(20),salary number(8));
emp_rec emp_rec_type;
begin
select first_name, salary, phone_number into emp_rec from employees where employee_id=120;
dbms_output.put_line('emp_rec.first_name is :='||emp_rec.first_name||' emp_rec.salary is :='||emp_rec.salary);
dbms_output.put_line('emp_rec.phone_number is :='||emp_rec.phone_number);
end;


-- Not null constraint in record
set serveroutput on
declare
type emp_rec_type is record ( 
    first_name varchar2(1000) not null:='John',
    salary number(10));
emp_rec emp_rec_type;
begin
--emp_rec.first_name:='';
emp_rec.salary:=100;
dbms_output.put_line(emp_rec.first_name || ' ,'||emp_rec.salary);
end;
/

===================================================================================================

CREATE TYPE <type_name_db> IS RECORD
(
<column 1> <datatype>,
);

Syntax for declaration at subprogram level:
============================================

DECLARE
TYPE <type_name> IS RECORD
(
<column1> <datatype>,
);
BEGIN
<execution_section>;
END;

%RowType:
=========

declare
v_emp_rec employees%rowtype;
begin
select * into v_emp_rec from employees where employee_id=120;
dbms_output.put_line('The first name is: '||v_emp_rec.first_name);
dbms_output.put_line('The phone_numeber is: '||v_emp_rec.phone_number);
end;

======================================================================================================================


