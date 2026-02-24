=====================
-DYNAMIC SQL & PL-SQL
=====================

To build adhoc query and update application

static --> Action when compilation
Dynamic --> action when application running

-- Static query --> Early Binding
-- Dynamic Query --> Late Binding

Implementation Methods:
-----------------------

1)Execute Immediate
2)Using a package DBMS_SQL


1.Dynamic DML - Insert/update/delete
2.Dynamic DDL -- Drop and create table
3.Dynamic PLSQL block


	begin
		truncate table test;
	end;
	
	create table test1 as select * from customer_details;
	select * from test1;
	
	begin
		execute immediate 'truncate table test1';
	end;




create table test1 as select * from customer_details;
select * from test1;

begin
    execute immediate 'truncate table test1';
end;


create table test1 as select * from customer_details;
select * from test1;


create or replace procedure proc_drop_table(table_name varchar2)
is
begin
    execute immediate 'drop table ' || table_name;
end;

exec proc_drop_table('test1');


-- how to drop multiple tables


begin
    for rec in (select table_name from all_tables where upper(table_name) like '%BKP%')
    loop
        execute immediate 'drop table ' || rec.table_name;
    end loop;
end;



example 2:

	create or replace procedure upd_dynamic_customer(p_table varchar2, p_column varchar2, p_cust_id number)
	is
	begin
		execute immediate 'update '||p_table||' set '||p_column||' = sysdate where cust_id = '||p_cust_id;
	end;

	--select * from s_customer_scd;

	exec upd_dynamic_customer('customer_details', 'dob', 100002);
	
----------------------------------------------------------------------------------------------------------

create or replace procedure table_count
is
    v_count integer;
begin
    for r in (select table_name, owner from all_tables where owner = 'HR')
    loop
        execute immediate 'select count(*) from ' || r.table_name into v_count;
        INSERT INTO STATS_TABLE(TABLE_NAME, SCHEMA_NAME, RECORD_COUNT, CREATED)
        VALUES (r.table_name, r.owner, v_count, SYSDATE);
    end loop;
end;

----------------------------------------------------------------------------------------------------------
-- Procedure to create table runtime

CREATE OR REPLACE PROCEDURE GENERATE_NEW_TABLE
    (TEMP_PRODS varchar2, COLUMNS_DATATYPES varchar2)
is
    l_str varchar2(200);
begin
    l_str :=
        'CREATE TABLE '||TEMP_PRODS||'('||COLUMNS_DATATYPES||')';
    dbms_output.put_line(l_str);
    execute immediate l_str;
end;

Procedure created.

EXEC GENERATE_NEW_TABLE('PRODUCTS','ID Number, PRODUCT_NAME VARCHAR2(50), QUANTITY NUMBER')
CREATE TABLE PRODUCTS(ID Number, PRODUCT_NAME VARCHAR2(50), QUANTITY NUMBER)

PL/SQL procedure successfully completed.

============================================================================================