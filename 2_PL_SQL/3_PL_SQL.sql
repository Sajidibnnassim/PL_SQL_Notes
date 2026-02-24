--control statement

1. IF statement

	if condition then
	statement
	end if;
	-----------------------
	if condition then
	statement
	ELSE
	statement
	end if;
	-----------------------
	if condition then
	statement;
	elsif condition then
	statement;
	elsif condition then
	statement;
	else
	statement
	end if;
	
	
2. Case statement

	case when condition then
	statement
	end case;
	
	case when condition then
	statement;
	else
	statement;
	end case;
	
	
-------------------------------------------------
--Example 1:
clear screen;
set serveroutput on;

DECLARE
	a boolean := false;
begin
	if a then
		dbms_output.put_line('The condition is True');
	else
		dbms_output.put_line('The condition is false');
	end if;
end;

-------------------------------------------------
--Example 2:
clear screen;
set serveroutput on;

DECLARE
    a number := 10;
    b number :=  5;
BEGIN
    if a>b then
        dbms_output.put_line(a ||' is greater than '|| b);
    else
        dbms_output.put_line(b ||' is greater than '|| a);
    end if ;
end;

-------------------------------------------------
--Example 3:

clear screen;
set serveroutput on;

DECLARE
	a boolean := true;
	b boolean := false;
begin
	if (a and b) then
		dbms_output.put_line('Line 1');
	END IF;
	if (a or b) then
		dbms_output.put_line('Line 2');
	END IF;
	if (not a) then
		dbms_output.put_line('Line 3');
	else
		dbms_output.put_line('Line 4');
	END IF;
	if (not b) then
		dbms_output.put_line('Line 5');
	else
		dbms_output.put_line('Line 6');
	END IF;
end;
	
-------------------------------------------------
--Example 4:	

clear screen;
set serveroutput on;

DECLARE
	v_max_matches number(10);
begin
	select max(matches) into v_max_matches 
	from batsman_data_odi;
	
	dbms_output.put_line('The Maximum Matches'||v_max_matches);
	
	if v_max_matches > 20 then
		delete from batsman_data_odi where matches = v_max_matches;
	end if;
end;


-------------------------------------------------------------------------------------------------------------------

--1. simple loop:
	loop ...end loop
	
--2. while loop
	while(condition)loop......end loop;
	
--3. for loop
	for .....loop..... end loop;
	
	
--1. simple loop:	
----------------------------------------------------
clear screen;
set serveroutput on;
DECLARE
c number := 1;
begin
	loop
		dbms_output.put_line('Welcome to PLSQL '||c);
		c:=c+1;
	exit when c>5;
	end loop;
end;

----------------------------------------------------
--print even numbers 0 to 10

clear screen;
set serveroutput on;
declare
c number := 0;
begin	
	loop
		c:= c+2;
		dbms_output.put_line(c);
	exit when c >= 10;
	end loop;
end;

-----------------------------------------------------

clear screen;
set serveroutput on;
declare
c number := 1;
begin	
	loop
		dbms_output.put_line('Page '||c||' of 50');
		c:= c+1;
	exit when c >= 50;
	end loop;
end;


--2. while loop
-----------------------------------------------------

clear screen;
set serveroutput on;
declare
c number:= 0;
begin
	while(c<5)
	loop
		dbms_output.put_line('Hello');
		c:=c+1;
	end loop;
end;

--3. for loop	
-----------------------------------------------------

clear screen;
set serveroutput on;
declare
c1 number;
begin
	for c1 in 1..5
	loop
	dbms_output.put_line('Hello');
	end loop;
end;

-----------------------------------------------------

clear screen;
set serveroutput on;
declare
c1 number;
begin
	for c1 in 1..5
	loop
	dbms_output.put_line(c1);
	dbms_output.put_line('Hello');
	end loop;
end;

-----------------------------------------------------

clear screen;
set serveroutput on;
declare
c1 number;
begin
	for c1 in reverse 1..5
	loop
	dbms_output.put_line(c1);
	dbms_output.put_line('Hello');
	end loop;
end;