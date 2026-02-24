============
Collections:
============

Collections are used in some of the most important performance optimization features of PL/SQL, such as 

BULK COLLECT. SELECT statements that retrieve multiple rows with a single fetch, increasing the speed of data retrieval.

FORALL. Inserts, updates, and deletes that use collections to change multiple rows of data very quickly.

Table functions. PL/SQL functions that return collections and can be called in the FROM clause of a SELECT statement.

A Collection is an ordered group of logically related elements.

Main Purpose of using collection is to improve performance.

Using collection we can load all records once from database into local memory and then we can perform operations on it and save it back to database. It reduces calls to database.

Oracle provided 3 types of collection
====================================

VARRAY - variable array
Nested Table
Associative Array


Collections are used along with:
================================
Bulk collect
Forall
Table functions to improve performance.


You can also use collections to work with lists of data in your program that are not stored in database tables.

Let’s start by defining a common collections vocabulary:

Index value: The location of the data in a collection. Index values are usually integers but one type of collection can also be strings.

Element: The data stored at a specific index value in a collection. Elements in a collection are always of the same type (all of them are strings, dates, or records). PL/SQL collections are homogeneous.

Sparse: A collection is sparse if there is at least one index value between the lowest and highest defined index values that is not defined. For example, a sparse collection has an element assigned to index value 1 and another to index value 10 but nothing in between. The opposite of a sparse collection is a dense one.

Method: A collection method is a procedure or function that either provides information about the collection or changes the contents of the collection. Methods are attached to the collection variable with dot notation (object-oriented syntax), as in my_collection.FIRST.



Three types of collections
==========================

Collections have been enhanced in several ways through the years and across Oracle Database versions. There are now three types of collections to choose from, each with its own set of characteristics and each best suited to a different circumstance:

Associative array. The first type of collection available in PL/SQL, this was originally called a "PL/SQL table" and it can be used only in PL/SQL blocks. Associative arrays can be sparse or dense and can be indexed by integer or string.

Nested table. The nested table can be used in PL/SQL blocks, in SQL statements, and as the data type of columns in tables. Nested tables can be sparse but are almost always dense. They can be indexed only by integer. You can use the MULTISET operator to perform set operations and to perform equality comparisons on nested tables.

Varray. The varray (variable-size array) can be used in PL/SQL blocks, in SQL statements, and as the data type of columns in tables. Varrays are always dense and indexed by integer. When a varray type is defined, you must specify the maximum number of elements allowed in a collection declared with that type.

The associative array is the most commonly used collection type, but nested tables have some powerful, unique features (such as MULTISET operators) that can simplify the code needed to use your collection.

VARRAY - variable array
Nested Table
Associative Array




1. VARRAYS: variable size array

	arrays
	pre-defined size
	index starts with 1
	cannot delete elements.


Nested Tables:
	-- List
	-- Variable Size
	-- Index starts with 1
	-- can delete the element within the array
	-- will not define maximum limit

Associative Arrays - Index by tables:
	-- Indexing can be done with strings
	-- Map
	-- Key:value


Steps in Collections:

1.Define
2.Declare
3.Initialize
4.Assign
5.Access


-----------------------------------------------------------------------------------------
Varray:
-------

declare
    type v_array_type is varray(7) of varchar2(30);
    address v_array_type := v_array_type(null, null, null, null, null, null, null);
begin
    address(1) := 'G2';
    address(2) := 'ABC flat';
    address(3) := 'kalyan';
    address(4) := 'Mumbai new';
    address(5) := 'Mumbai';
    address(6) := 'India';
    address(7) := '546354';
    dbms_output.put_line('The city f customer is: ' || address(4));
end;



Declare
	Type v_array_type is varray(8) of varchar2(40);
	v_color v_array_type := v_array_type(null, null, null, null, null, null, null, null);
begin
v_color(1) := 'Red';
v_color(2) := 'Black';
v_color(3) := 'Blue';
v_color(4) := 'Green';
v_color(5) := 'Yellow';
v_color(6) := 'Gray';
v_color(7) := 'White';
v_color(8) := 'Orange';
dbms_output.put_line('v_color(4) ' || v_color(4));
end;



Collection Methods:
===================

limit – maximum number of value of varray

count – how many elements stored in the varray (actually initialized)

first – First index value (immutable) – could not delete any element

last – last index value

trim – last elements will be deleted

delete – delete all the elements in varray, can not delete specific element

extend – extend the number of elements
prior(n) – index of prior element
next(n) – index of next element



Declare
	Type v_nested_table_type is table of varchar2(40);
	v_color v_nested_table_type := v_nested_table_type(null, null, null, null, null, null, null, null);
begin
    v_color(1) := 'Red';
    v_color(2) := 'Black';
    v_color(3) := 'Blue';
    v_color(4) := 'Green';
    v_color(5) := 'Yellow';
    v_color(6) := 'Gray';
    v_color(7) := 'White';
    v_color(8) := 'Orange';
    dbms_output.put_line('v_color(4) ' || v_color(4));
end;



Declare
	Type v_nested_table_type is table of varchar2(40);
	v_color v_nested_table_type := v_nested_table_type(null, null, null);
begin
v_color(1) := 'Red';
v_color(2) := 'Black';
v_color(3) := 'Blue';
v_color.extend(4);
v_color(4) := 'Green';
dbms_output.put_line('v_color(4) ' || v_color(4));
dbms_output.put_line('v_limit ' || v_color.limit);
dbms_output.put_line('v_count ' || v_color.count);
dbms_output.put_line('v_first_index ' || v_color.first); -- index of first element
dbms_output.put_line('v_last_index ' || v_color.last);
end;



Declare
	Type v_nested_table_type is table of varchar2(40);
	v_color v_nested_table_type := v_nested_table_type(null, null, null);
begin
v_color(1) := 'Red';
v_color(2) := 'Black';
v_color(3) := 'Blue';
dbms_output.put_line('v count ' || v_color.count);
v_color.extend(4);
v_color(4) := 'Green';
dbms_output.put_line('v_color(4) ' || v_color(4));
dbms_output.put_line('v_limit ' || v_color.limit); -- will give null since it doesn't have upper limit
dbms_output.put_line('v_count ' || v_color.count);
dbms_output.put_line('v_first_index ' || v_color.first); -- index of first element
dbms_output.put_line('v_last_index ' || v_color.last);
dbms_output.put_line('v_last_prior ' || v_color.prior(3));
--v_color.delete(2);
v_color.delete;
dbms_output.put_line('v count ' || v_color.count);
end;



-Associative array: Index by table

'plsql' : 'Procedural Language for sql'
'sql'	: 'Structured Query Language'

--In both VARRAY and Nested tables, the index is predefined and maintained by Oracle.

--In Associative array the index and the elements will be defined by user.

--Associative array is set of key value pair. Each key is unique and it is used to locate the elements 
	
	variable_name(index)



Declare
Type v_array_type is table of varchar2(40) index by varchar2(10);
v_color v_array_type;
begin
    v_color('color1') := 'Red';
    v_color('color2') := 'Black';
    v_color('color3') := 'Blue';
    v_color('color4') := 'Green';

    dbms_output.put_line('v_color(3) ' || v_color('color3'));
end;



Declare
	Type v_array_type is table of varchar2(40) index by varchar2(10);
	v_color v_array_type;
begin
v_color('color1') := 'Red';
v_color('color2') := 'Black';
v_color('color3') := 'Blue';
v_color('color4') := 'Green';

dbms_output.put_line('v_color(3) ' || v_color('color3'));
dbms_output.put_line('v_color(3).first ' || v_color.first);
dbms_output.put_line('v_color(3).last ' || v_color.last);
dbms_output.put_line('v_color(3).count ' || v_color.count);
--v_color.delete;
--v_color.delete('color3');
dbms_output.put_line('v_color(3).count ' || v_color.count);
end;



Methods will not be available:

	Limit
	Trim
	Extend
-----------------------------------------------------------------------------
-Bulk Collect and Bulk bind:

	--If we process or select huge volume of data PLSQL block, performance issue
	
	--Bulk collect --selecting the data table
	
	--Bulk bind    --processing the data


==============
-Bulk Collect:
==============
Huge volume of data, face issues on performance

BULK COLLECT reduces context switches between SQL and PL/SQL engine and allows SQL engine to fetch the records at once.

A bulk collect is a method of fetching data where the PL/SQL engine tells the SQL engine to collect many rows at once and place them in a collection.


The SQL engine retrieves all the rows and loads them into the collection and switches back to the PL/SQL engine.

You can use BULK COLLECT in all these forms:

SELECT column(s) BULK COLLECT INTO collection(s)

FETCH cursor BULK COLLECT INTO collection(s)

EXECUTE IMMEDIATE query_string BULK COLLECT INTO collection(s)


Syntax:

SELECT <column1> BULK COLLECT INTO bulk_variable FROM <table_name>;

FETCH <cursor_name> BULK COLLECT INTO <bulk_variable>;



-WHAT IS FOR ALL

The FORALL helps us to perform Data Manipulation Language (DML) operations on data in bulk. It is very similar to the FOR loop statement except that in FOR loop process happens at record level whereas in FORALL there is no LOOP concept. Instead, the entire data present in the given range is processed at the same time. This helps in performance tuning by reducing the number of context switches.

Syntax:
For all <looping_variable> in <lower_Range>..<Higher_Range>

Limit Clause
If we are fetching a bulk load of data, then bulk collect can consume a lot of session memory depending on the size of data, and this can raise an error depending on the specification of the system on which you are running the process. To solve this problem in Oracle, use the Limit Clause for bulk collect. The limit clause lets you restrict the number of rows fetched during bulk collect, improving performance and ensuring section memory will never run out.

LIMIT <cursor_name> bulk collect into <bulk_variable> limit <size>;


Here are some things to know about how BULK COLLECT works:

--It can be used with all three types of collections: associative arrays, nested tables, and VARRAYs.
--You can fetch into individual collections (one for each expression in the SELECT list) or a single collection of records
--The collection is always populated densely, starting from index value 1.
--If no rows are fetched, then the collection is emptied of all elements.

Example for Context switching:
	create table bulk_table (id number);
	create table bulk_bind (id number);


begin
    for i IN 1..1000000
    loop
        insert into bulk_table values(i);
    end loop;
    commit;
end;
--26.71 sec

select count(*) from bulk_table;


--Bulk collect to avoid context switching:

declare
type rt is table of bulk_table%rowtype;
vt rt;
begin
    select * bulk collect into vt from bulk_table;
    forall i IN 1..vt.count
        insert into bulk_bind values vt(i);
    commit;
end;

select count(*) from bulk_table;


-- select statement in PLSQL block

set serveroutput on;
clear screen;
declare
  v_first_name hr.employees.first_name%type;
  v_emp_salary hr.employees.salary%type;
begin
  select first_name, salary into v_first_name, v_emp_salary from employees where employee_id = 120;
  dbms_output.put_line('The first_name of the employee is ' || v_first_name);
  dbms_output.put_line('The salary of the employee is ' || v_emp_salary);
exception
  when no_data_found then
    dbms_output.put_line('No data found for this employee');
  when too_many_rows then
    dbms_output.put_line('Many rows are returned from base table');
end;


-- Using cursor

declare
  vemp_name EMPLOYEES.FIRST_NAME%TYPE;
  vemp_salary EMPLOYEES.salary%TYPE;
  cursor c1 is select first_name, salary from employees;
begin
  open c1;
  loop
    fetch c1 into vemp_name, vemp_salary;
    exit when c1%notfound;
    dbms_output.put_line(vemp_name || vemp_salary);
  end loop;
  close c1;
end;

-- Bulk collect and Composite variable:

set SERVEROUTPUT ON
declare
  type nt_salary_type is table of number(10);
  nt_salary nt_salary_type := nt_salary_type();

begin
  select salary bulk collect into nt_salary from employees;

  for i in nt_salary.first..nt_salary.last
  loop
    dbms_output.put_line(nt_salary(i));
  end loop;
end;



CREATE OR REPLACE PROCEDURE increase_salary (
    department_id_in IN employees.department_id%TYPE,
    increase_pct_in IN NUMBER
)
IS
BEGIN
    FOR employee_rec IN (
        SELECT employee_id
        FROM employees
        WHERE department_id = increase_salary.department_id_in
    )
    LOOP
        UPDATE employees emp
        SET emp.salary = emp.salary +
                        emp.salary * increase_salary.increase_pct_in
        WHERE emp.employee_id = employee_rec.employee_id;
        -- DBMS_OUTPUT.PUT_LINE ('Updated ' || SQL%ROWCOUNT);
    END LOOP;
END increase_salary;

--Suppose there are 10000 employees in department 15. When I execute this block

BEGIN
    increase_salary (50, .10);
    ROLLBACK; -- to leave the table in its original state
END;



--Bulk collect to fetch Employees Data:

DECLARE
  TYPE employees_t IS TABLE OF employees%ROWTYPE;
  l_employees employees_t;
BEGIN
  SELECT *
  BULK COLLECT INTO l_employees
  FROM employees;

  DBMS_OUTPUT.put_line('Total Count: ' || l_employees.COUNT);

  FOR indx IN 1 .. l_employees.COUNT
  LOOP
    DBMS_OUTPUT.put_line(l_employees(indx).last_name);
  END LOOP;
END;
/



DECLARE
    TYPE employees_t IS TABLE OF employees%ROWTYPE;
    l_employees employees_t;
BEGIN
    SELECT *
    BULK COLLECT INTO l_employees
    FROM employees;

    DBMS_OUTPUT.put_line('Total Count: ' || l_employees.COUNT);

    FOR indx IN 1 .. l_employees.COUNT
    LOOP
        DBMS_OUTPUT.put_line(l_employees(indx).last_name);
    END LOOP;
END;



DECLARE
    c_limit CONSTANT PLS_INTEGER DEFAULT 100;
    CURSOR emp_cur IS SELECT * FROM employees;

    TYPE employee_aat IS TABLE OF employees%ROWTYPE INDEX BY BINARY_INTEGER;
    l_employee employee_aat;
BEGIN
    OPEN emp_cur;
    LOOP
        FETCH emp_cur BULK COLLECT INTO l_employee LIMIT c_limit;
        EXIT WHEN l_employee.COUNT = 0;

        DBMS_OUTPUT.put_line('Retrieved ' || l_employee.COUNT);

        FOR indx IN 1 .. l_employee.COUNT
        LOOP
            DBMS_OUTPUT.put_line(
                l_employee(indx).employee_id || ' - ' ||
                l_employee(indx).last_name);
        END LOOP;
    END LOOP;
    CLOSE emp_cur;
END;




-- Bulk collect and Composite variable:

set SERVEROUTPUT ON
declare
  type nt_salary_type is table of number(10);
  nt_salary nt_salary_type := nt_salary_type();

begin
  select salary bulk collect into nt_salary from employees;

  for i in nt_salary.first..nt_salary.last
  loop
    dbms_output.put_line(nt_salary(i));
  end loop;
end;










===================================================================================================================









=======================================================================================================================
PPT Ke Screenshots:
=======================================================================================================================
-Collection & Record

• Collection: In a collection, the internal components always have the same data type are called the elements

• Record: In a record, the internal components can have different data type are called field


...............................................................................................
-A collection is a ordered group of logically related elements

Address of the employee: Address
Door_no:
Street Name:
Area:
City:
State:
Postal Code:


...............................................................................................
-Collection
Varray
Nested Table
Index by Table or Associative array


...............................................................................................
-Varrays (Variable-Size Arrays)
A varray (variable-size array) is an array whose number of elements can vary from zero (empty) to the declared maximum size.

To access an element of a varray variable, use the syntax variable_name(index). The lower bound of index is 1; the upper bound is the current number of elements. The upper bound changes as you add or delete elements, but it cannot exceed the maximum size. When you store and retrieve a varray from the database, its indexes and element order remain stable.

A varray example: a variable named Grades, which has maximum size 10 and contains seven elements. Grades(n) references the nth element of Grades. The upper bound of Grades is 7, and it cannot exceed 10.

The database stores a varray variable as a single object. If a varray variable is less than 4 KB, it resides inside the table of which it is a column; otherwise, it resides outside the table but in the same tablespace.

An uninitialized varray variable is a null collection. You must initialize it, either by making it empty or by assigning a non-NULL value to it.


...............................................................................................
-VARRAY

Define
Declare			< DECLARE: Type v_array_type is varray(8) of varchar2(40); >
Initialize
Assign
Access


...............................................................................................
VARRAY:
Declare
Type v_array_type is varray(8) of varchar2(40);

v_color v_array_type := v_array_type(null,null,null,null,null,null,null,null);

begin
v_color(1) := 'Red';
v_color(2) := 'Black';
v_color(3) := 'Blue';
v_color(4) := 'Green';
v_color(5) := 'Yellow';
v_color(6) := 'Gray';
v_color(7) := 'White';
v_color(8) := 'Orange';
dbms_output.put_line('v_color(4) '|| v_color(4));
end;


...............................................................................................
-Associative Arrays:

An associative array (formerly called PL/SQL table or index-by table) is a set of key-value pairs. Each key is a unique index, used to locate the associated value with the syntax variable_name(index).

The data type of index can be either a string type (VARCHAR2, VARCHAR, STRING, or LONG) or PLS_INTEGER. Indexes are stored in sort order, not creation order. For string types, sort order is determined by the initialization parameters NLS_SORT and NLS_COMP.

Like a database table, an associative array:

Is empty (but not null) until you populate it

Can hold an unspecified number of elements, which you can access without knowing their positions

Unlike a database table, an associative array:

Does not need disk space or network operations

Cannot be manipulated with DML statements


...............................................................................................
-Nested Tables:

In the database, a nested table is a column type that stores an unspecified number of rows in no particular order.

When you retrieve a nested table value from the database into a PL/SQL nested table variable, PL/SQL gives the rows consecutive indexes, starting at 1. Using these indexes, you can access the individual rows of the nested table variable. The syntax is variable_name(index). The indexes and row order of a nested table might not remain stable as you store and retrieve the nested table from the database.

The amount of memory that a nested table variable occupies can increase or decrease dynamically, as you add or delete elements.

An uninitialized nested table variable is a null collection. You must initialize it, either by making it empty or by assigning a non-NULL value to it.
-----------------------------------------------------------------------------------------------------------------


