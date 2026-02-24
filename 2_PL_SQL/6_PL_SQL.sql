--FUNCTIONS

A function is a named PL/SQL Block which is similar to a procedure. The major difference between PL/SQL function or procedure, function return always value where as procedure may or may not return value.

A function is the subprogram that returns a value when called. It is stored in database or declared within a block.

Functions can return more than one value via OUT parameter. Functions can accept default values

CREATE [OR REPLACE] FUNCTION function_name [(
parameter_1 [IN] [OUT] data_type,
parameter_2 [IN] [OUT] data_type,
parameter_N [IN] [OUT] data_type]
RETURN return_data_type
IS
--the declaration statements
BEGIN
-- the executable statements
return return_value;
EXCEPTION
-- the exception-handling statements
END;

------------------------------------------------------------------------------------------------------------------------------

An IN parameter is a read-only parameter. If the function tries to change the value of the IN parameters, the compiler will issue an error message. You can pass a constant, literal, initialized variable, or expression to the function as the IN parameter.

An OUT parameter is a write-only parameter. The OUT parameters are used to return values back to the calling program. An OUT parameter is initialized to default value of its type when the function begins regardless of its original value before being passed to the function.

An IN OUT parameter is read and write parameter. It means the function reads value from an IN OUT parameter, change its value and return it back to the calling program.

The function must have at least one RETURN statement in the execution section. The RETURN clause in the function header specifies the data type of returned value.

-------------------------------------------------------------------------------------------------
create or replace function f_count
return number
is
    v_count number;
begin
    select count(*) into v_count from employees;
    return v_count;
end;

select f_count() from dual;

-------------------------------------------------------------------------------------------------
create or replace function f_count(v_department_id out number, v_count out number)
return number
is
    v_count number;
    v_department_id number;
begin
    select department_id, count(*) into v_count from employees
    where department_id is not null group by department_id;
    return v_count;
end;


-------------------------------------------------------------------------------------------------
create or replace function hello_function(p_name IN varchar2)
return varchar2
as
    v_result varchar2(100);
begin
    v_result := 'Hello ' || p_name;
    return v_result;
end hello_function;

select HELLO_FUNCTION('SAJID') from dual;


-------------------------------------------------------------------------------------------------
create or replace function salary_hike(p_emp_id IN number)
return number
as
    v_job employees.job_id%type;
    v_sal employees.salary%type;
    v_raise number(3,2);
    v_new_sal number(6);
begin
    select job_id, salary into v_job, v_sal from employees where employee_id = p_emp_id;
    case
        when v_job = 'AD_VP' then
            IF v_sal < 20000 then v_raise := 0.50;
            else v_raise := 0;
            end IF;
        when v_job = 'clerk' then
            IF v_sal < 1500 then v_raise := 0.20;
            else v_raise := 0;
            end IF;
    end case;
    if(v_raise > 0) then
        v_new_sal := v_sal + v_sal * v_raise;
    else
        v_new_sal := v_sal;
    end if;
    return v_new_sal;
end salary_hike;

select salary_hike(101) from dual;

select * from employees;


-------------------------------------------------------------------------------------------------
-----------------------------
employee_id IN

salary, >10000		10%
salary, <10000		20%
-----------------------------
create or replace function emp_fun(v_emp_id in number)
return number
is
    v_salary number(8);
    v_new_sal number(10);
begin
    select salary into v_salary from employees where employee_id = v_emp_id;
    if(v_salary > 10000) then
        v_new_sal := v_salary + (v_salary * 0.1);
    else
        v_new_sal := v_salary + (v_salary * 0.2);
    end if;
    return v_new_sal;
end;

select emp_fun(120) from employees;

select employee_id, salary, emp_fun(employee_id) from employees;


-------------------------------------------------------------------------------------------------
--leap year or non leap year:

create or replace function IS_LEAP_YEAR(nYr in number) return varchar2 is
    v_day varchar2(2);
begin
    select to_char(last_day(to_date('01-FEB-' || to_char(nYr), 'DD-MON-YYYY')), 'DD')
    into v_day from dual;
    if v_day = '29' then  -- if v_day = 29 then it must be a leap year, return TRUE
        return 'LEAP YEAR';
    else
        return 'NON LEAP YEAR';  -- otherwise year is not a leap year, return false
    end if;
end;


select IS_LEAP_YEAR(2023) from dual;

-------------------------------------------------------------------------------------------------

select substr('Nic IT Academy', 5) from dual;

select substr('Nic IT Academy', 1, 3) from dual;

--function overloading

-------------------------------------------------------------------------------------------------

-- creating table person_info

CREATE TABLE employee_info
(
    EMP_ID number(5) primary key,
    FIRST_NAME varchar2(20),
    LAST_NAME varchar2(20)
);

-- creating table emp_address_details

CREATE TABLE emp_address_details
(
    EMP_ADDRESS_ID number(5) primary key,
    EMP_ID number(5) references employee_info(emp_id),
    CITY varchar2(15),
    STATE varchar2(15),
    COUNTRY varchar2(20),
    ZIP_CODE varchar2(10)
);

INSERT INTO employee_info VALUES (10, 'Rakesh', 'Sharma');
INSERT INTO employee_info VALUES (20, 'John', 'Paul');

INSERT INTO emp_address_details VALUES (101, 10, 'Vegas', 'Nevada', 'US', '88901');
INSERT INTO emp_address_details VALUES (102, 20, 'Carson', 'Nevada', 'US', '90220');

commit;


-------------------------------------------------------------------------------------------------
-- creating function get_complete_address

create or replace FUNCTION get_complete_address(in_emp_id IN NUMBER)
RETURN VARCHAR2
IS emp_details VARCHAR2(130);

BEGIN

    SELECT 'Name-' || emp.first_name || ' ' || emp.last_name || ', ' ||
           'City-' || address.city || ', State-' || address.state || ', ' ||
           'Country-' || address.country || ', ZIP Code-' || address.zip_code
    INTO emp_details
    FROM employee_info emp, emp_address_details address
    WHERE emp.emp_id = in_emp_id
      AND address.emp_id = emp.emp_id;

    RETURN(emp_details);

END get_complete_address;

SELECT get_complete_address(10) AS "Emp Address" FROM DUAL;

SET SERVEROUTPUT ON;
EXECUTE dbms_output.put_line(get_complete_address(20));


select emp_id, first_name, get_complete_address(emp_id) address from employee_info;


-------------------------------------------------------------------------------------------------
--creating function

CREATE OR REPLACE FUNCTION calculate_tax(personId NUMBER)
RETURN NUMBER
IS tax NUMBER(10,2);

BEGIN
    tax := 0;
    SELECT (sum(salary)*30)/100 INTO tax FROM person_salary_details WHERE person_id = personId;
    RETURN tax;
END calculate_tax;


SELECT person.fullname, sum(sal.salary) AS AnnualSalary, sal.year, calculate_tax(101) AS tax
FROM person, person_salary_details sal
WHERE person.person_id = 101 AND sal.year = 2016
GROUP BY person.fullname, sal.year;


-------------------------------------------------------------------------------------------------

DML Transactions in PL/SQL:
DML stands for Data Manipulation Language. These statements are mainly used to perform the manipulation activity. It deals with the below operations.

Data Insertion
Data Update
Data Deletion
Data Selection

In PL/SQL, we can do the data manipulation only by using the SQL commands.

INSERT Statement:
BEGIN
INSERT INTO <table_name>(<column1>, <column2>, ... <column_n>)
VALUES(<value1>, <value2>, ... <value_n>);
END;

Example:
begin
insert into customer values(100, 'NIC IT Academy', 9090909090, 32, 20);
COMMIT;
end;

-------------------------------------------------------------------------------------------------

select * from customer;

drop table customer;

create table customer
(
    cust_id number,
    cust_name varchar2(30),
    mobile number(10),
    age number,
    city_id number
);


create or replace procedure insert_cust
as
begin
    insert into customer values(100, 'NIC IT Academy', 9090909090, 32, 20);
    COMMIT;
end;

select * from customer;

exec insert_cust;

---------------------------------------------------------------------------

create or replace procedure insert_cust
(in_cust_id number, in_cust_name varchar2, in_mobile_no number, in_age number, in_city_id number)
as
begin
    insert into customer values(in_cust_id, in_cust_name, in_mobile_no, in_age, in_city_id);
    COMMIT;
end;

select * from customer;

truncate table customer;

exec insert_cust(100,'NIC IT ACADEMY',8888997467,30,23);
exec insert_cust(101,'NIC IT ACADEMY',8888997467,30,23);
exec insert_cust(103,'NIC IT ACADEMY',8888997467,30,23);



=============================================================================================
Function overloading:
create or replace function ADD_NUM(A NUMBER, B NUMBER) return number
IS
c number;
BEGIN
c:=A+B;
return c;
END;

create or replace function ADD_NUM(A NUMBER, B NUMBER, C NUMBER) return number
IS
d number;
BEGIN
d:=A+B+C;
return d;
END;

--select add_num(5+10) from dual;
select add_num(3,4,6) from dual;
select add_num(3,4) from dual;

----------------------------------------------------------------------
ORA-06553: PLS-306: wrong number or types of arguments in call to 'ADD_NUM'
06553. 00000 - "PLS-%s: %s"
*Cause:
*Action:
Error at Line: 20 Column: 8
----------------------------------------------------------------------


-- How to over come this?

We have to create a package.

create or replace package pkg_test as
function area (a in number) return number;
