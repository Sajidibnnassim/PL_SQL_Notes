begin
dbms_output.put_line('Welcome');
end;

--to view o/p
VIEW-->DBMS_OUTPUT

--------------------------------------------------------------------------------------------------------

--Anonymous Block - Very Basic Block

SET SERVEROUTPUT ON;

begin
dbms_output.put_line('Welcome');
end;

-----------------------------------------------------------------------------------------------------------

--PLSQL Anonymous block to add two numbers

declare
number1  number(10);
number2  number(10);
begin
number1:= 10;
number2:= 10;

dbms_output.put_line('The Addition of Two Numbers are: ' || (number1 + number2));

end;
------------------------------------------------------------------------------------------------------------

--PLSQL Anonymous block to add two numbers

declare
number1  number(10);
number2  number(10);
begin
number1:= 10;
number2:= 10;

dbms_output.put_line('The Addition of '|| number1 ||' and '||Number2||' are: ' || (number1 + number2));

end;
----------------------------------------

declare
number1  number(10) := 10;
number2  number(10) := 10;
begin

dbms_output.put_line('The Addition of '|| number1 ||' and '||Number2||' are: ' || (number1 + number2));

end;
------------------------------------------------------------------------------------------------------------

--PLSQL Anonymous block to add two numbers with decimal values

declare
number1  number(10,2) := 10.5;
number2  number(10,2) := 20;
begin

dbms_output.put_line('The Addition of '|| number1 ||' and '||Number2||' are: ' || (number1 + number2));

end;

----------------------------------------

declare
number1  number(10,2) := 10.5;
number2  number(10,2) := 20;
result number(10,2);

begin
result :=  (number1 + number2);
dbms_output.put_line('The Addition of '|| number1 ||' and '||Number2||' are: ' || result );

end;
------------------------------------------------------------------------------------------------------------

----PLSQL Anonymous block to add two numbers with decimal values with User Input

declare
number1  number(10,2) := &number1;
number2  number(10,2) := &number2;
result number(10,2);

begin
result :=  (number1 + number2);
dbms_output.put_line('The Addition of '|| number1 ||' and '||Number2||' are: ' || result );

end;
-----------------------------------------------------------------------------------------------------------

--This works for single records only if we fetch multiple records then Cursor is to be used.

--select * from asiacup;

declare
v_as_cp varchar2(100);
begin
select team into v_as_cp from asiacup where id = 7;
dbms_output.put_line('The id of the asiacup is: '||v_as_cp);
end;


--select * from employees where employee_id =154;

declare
v_em_id varchar2(100);
v_em_mail varchar2(100);
begin
select employee_id,email into v_em_id,v_em_mail from employees where employee_id = 154;
dbms_output.put_line('The id of the employee is: '||v_em_id||' and email is: ' || v_em_mail);
end;
-----------------------------------------------------------------------------------------------------------------

begin
insert into customer (cust_id,cust_name,mobile_no,age,city_id)
values(100,'NIC',8888899,62,40)
end;

select * from customer;


--same way we can do multiple DDL and DML operations
-----------------------------------------------------------------------------------------------------------------

--Whenever there's some change in the dataset of database in future we can get error in the declaration so don't hardcode the columns  instead use %Type.

--eg : if mobile number is altered with "+91-8888997" from "8888997"

declare
v_mobile_no  hr.customer.mobile_no%type;
begin
select mobile_no into v_mobile_no from customer where cust_id = 1002;
dbms_output.put_line('the mobile no is'||v_mobile_no);
end;


--Since %type is column specific and for all the columns we need to declare individually..
--So we can take %Rowtype and declare table specific so that we can use all the columns.


declare
v_customer  hr.customer%rowtype;
begin
select * into v_customer from customer where cust_id = 1002;
dbms_output.put_line('the Customer name is'||v_customer.cust_name);
dbms_output.put_line('the Customer name is'||v_customer.dob);
end;