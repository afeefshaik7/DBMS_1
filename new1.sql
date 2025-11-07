-- Task



-- >>>>>>>>>>>>>>>>>>>>>>>
--drop table customers;
CREATE TABLE CUSTOMERS(
    c_id NUMBER PRIMARY KEY,
    name VARCHAR2(20),
    email VARCHAR2(30)
);

INSERT INTO CUSTOMERS(c_id,name,email)
VALUES
(1,'Alice','alice@gmail.com'),
(2,'Bob','bob@gmail.com'),
(3,'Charlie','charlie@gmail.com'),
(4,'Daina','diana@gmail.com');

INSERT INTO CUSTOMERS(c_id,name,email)
VALUES
(5,'Frank','frank@gmail.com');


select * from customers;

-- >>>>>>>>>>>>>>>>

--drop table products;


CREATE TABLE products(
    p_id NUMBER PRIMARY KEY,
    p_name VARCHAR2(10),
    price NUMBER
);

INSERT INTO products(p_id,p_name,price)
VALUES
(1,'Laptop',60000),
(2,'Table',8000),
(3,'Mouse',1000),
(4,'Keyborad',3000),
(5,'Tablet',36000);

select * from products;

-->>>>>>>>>>>>>>>>>>>>>>>>>>
--DROP TABLE orders;
CREATE TABLE orders(
    ord_id NUMBER PRIMARY KEY,
    cus_id NUMBER REFERENCES customers(c_id),
    pro_id NUMBER REFERENCES products(p_id),
    quantity NUMBER 
);



-->>>>>>>>>>>>>>>>>>>>>>>>>>>

 CREATE SEQUENCE ord_seq START WITH 1 INCREMENT BY 1;
 
 -- >>>>>>>>>>>>>>>
 
 
 CREATE OR REPLACE FUNCTION invoice_id
 RETURN VARCHAR2 IS
 BEGIN
    RETURN 'INV-' || LPAD(ord_seq.NEXTVAL,6,0);
END;
/



CREATE TABLE Invoices
(
    inv_id VARCHAR2(10) PRIMARY KEY,
    ID NUMBER REFERENCES orders(ord_id),
    invoice_date DATE DEFAULT CURRENT_DATE,
    total_amount NUMBER
);

CREATE OR REPLACE TRIGGER
inv_generator
AFTER INSERT ON orders
FOR each ROW
BEGIN
    -- TO INSERT THE NEW RECORD IN THE TRIGGER TABLE
    INSERT INTO Invoices(inv_id,ID,total_amount)
    VALUES(invoice_id(),
    :new.ord_id,
    :new.quantity * (select price from products 
        where p_id=:new.pro_id)
    );
END;
/


insert into orders 
values(101,1,3,10);


select * from Invoices;


create view customer_order_count as 
select c.name,p.p_name,count(*) as cnt
from customers c
join
orders o
on c.c_id=o.cus_id
join 
products p
on o.pro_id=p.p_id
group by c.name,p.p_name;


select * from customer_order_count;




create or replace view dept_counts
as
select department,count(*) as cnt
from employee 
group by department ;
--the below update will fail
update dept_counts set cnt=26 where department='SW';
select * from dept_counts;


-- ✅ Correct Oracle syntax:
SELECT LAST_DAY(SYSDATE) AS last_day_of_month FROM dual;
