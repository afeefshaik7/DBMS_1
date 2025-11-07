create table customers(
c_id number unique,
c_name varchar2(20)
);

create table products(
p_id number unique,
p_name varchar2(20),
price number
);

insert into customers values(1,'Alice');
insert into customers values(2,'Bob');
insert into customers values(3,'Charlie');

insert into products values(101,'Laptop',56000);
insert into products values(102,'Table',8000);
insert into products values(103,'Mouse',500);

create table orders(
ord_id VARCHAR2(20) PRIMARY KEY,
customer_id NUMBER REFERENCES customers(c_id),
product_id NUMBER REFERENCES products(p_id),
ord_date DATE DEFAULT CURRENT_DATE
);

SELECT * FROM customers;

SELECT * FROM products;

create sequence new_seq START WITH 1 INCREMENT BY 1;
--ALTER SEQUENCE new_seq RESTART START WITH 1;

CREATE OR REPLACE FUNCTION get_oid
RETURN VARCHAR2 AS
BEGIN
    RETURN 'ORD-' || LPAD(new_seq.NEXTVAL,6,0);
END;
/

INSERT INTO orders (ord_id,customer_id,product_id)
VALUES
(get_oid(),1,102),
(get_oid(),2,103),
(get_oid(),3,101),
(get_oid(),1,101);

select * from orders;


--Procedures

CREATE OR REPLACE PROCEDURE first_procedure(a  IN NUMBER)
IS
BEGIN
    FOR i IN 1..a LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/

 -- One way to call procedure
 EXEC first_procedure(10);
 
 --second way to call procedure
 
 BEGIN
    first_procedure(10);
END;
/

CREATE OR REPLACE PROCEDURE xyz (a IN NUMBER, b OUT NUMBER)
IS
BEGIN
    b := a * a;
END;
/


DECLARE
    input NUMBER;
    output NUMBER;
BEGIN
    input := 10;
    xyz(input,output);
    DBMS_OUTPUT.PUT_LINE(output);
END;
/

CREATE OR REPLACE PROCEDURE
updSalary(emp_id IN NUMBER,new_salary IN NUMBER)
IS 
BEGIN
    UPDATE employee SET salary = new_salary
    WHERE id  = emp_id;
END;
/

select * from employee;


EXEC updSalary(1,50000);
EXEC updSalary(1,55000);

-- DELETING THE EMPLOYEE

CREATE OR REPLACE PROCEDURE delete_emp
(emp_id IN NUMBER)
IS
BEGIN
    DELETE FROM EMPLOYEE WHERE id  = emp_id;
END;
/

SELECT * FROM employee WHERE id = 101;

EXEC delete_emp(101);

SELECT * FROM employee WHERE id = 101;


CREATE OR REPLACE PROCEDURE
getminmaxsal(dept_name IN VARCHAR2)
IS
    min_salary NUMBER;
    max_salary NUMBER;
BEGIN
    SELECT MIN(salary),MAX(salary) INTO
    min_salary,max_salary
    FROM employee WHERE department = dept_name;
    DBMS_OUTPUT.PUT_LINE('Highest ' || dept_name || ':' || max_salary);
    DBMS_OUTPUT.PUT_LINE('Lowest ' || dept_name || ':' || min_salary);
END;
/

EXEC getminmaxsal('HR');

--Triggers
-- It is mainly used that when the data has to be saved when the data is saved 
--example:
--to find the salary is increased from certain year to till now and the data has to saved 
-- how much does it incresed and date and time 
--  without writing the any select statement when the data gets updated


select * from employee;

create Table salary_change_log
(
    log_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    emp_id NUMBER REFERENCES employee(id),      -- Foriegn Key
    old_salary NUMBER NOT NULL,
    new_salary NUMBER NOT NULL,
    updated_on DATE DEFAULT CURRENT_DATE
);


--required trigger for the above table

CREATE OR REPLACE TRIGGER
sal_change_trigger
AFTER UPDATE ON employee
FOR each ROW
BEGIN
    -- TO INSERT THE NEW RECORD IN THE TRIGGER TABLE
    INSERT INTO salary_change_log
    (emp_id,old_salary,new_salary)
    VALUES(:OLD.id,:OLD.salary,:NEW.salary);
END;
/



