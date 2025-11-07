-- DROP TABLE department
CREATE TABLE department(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

-- DROP TABLE employee;
CREATE TABLE employee(
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    d_id INT
);

-- DROP TABLE professor
CREATE TABLE professor(
    pro_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    hod_id INT
);

-- DROP TABLE worker
CREATE TABLE worker(
    worker_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL
);
-- DROP TABLE payment
CREATE TABLE payment(
    min_salary INT,
    max_salary INT,
    grade VARCHAR(2)
);

-- INSERTS on department table
INSERT INTO department VALUES(101, 'HR');
INSERT INTO department VALUES(102, 'IT');
INSERT INTO department VALUES(103, 'Finance');
INSERT INTO department VALUES(104, 'Marketing');

-- INSERTS on employee table
INSERT INTO employee VALUES(1, 'Alice', 50000, 101);
INSERT INTO employee VALUES(2, 'Bob', 45000, 102);
INSERT INTO employee VALUES(3, 'Charlie', 60000, NULL);
INSERT INTO employee VALUES(4, 'Diana', 48000, 101);
INSERT INTO employee VALUES(5, 'Eve', 70000, 103);
INSERT INTO employee VALUES(6, 'Frank', 65000, 105);

-- INSERTS on professor table
INSERT INTO professor VALUES(1, 'Alice', 50000, 3);
INSERT INTO professor VALUES(2, 'Bob', 45000, NULL);
INSERT INTO professor VALUES(3, 'Charlie', 60000, NULL);
INSERT INTO professor VALUES(4, 'Diana', 48000, 2);
INSERT INTO professor VALUES(5, 'Eve', 70000, NULL);
INSERT INTO professor VALUES(6, 'Frank', 65000, 5);
INSERT INTO professor VALUES(7, 'Henry', 55000, 3);


-- INSERTs on worker table
INSERT INTO worker VALUES(1, 'Alice', 24500);
INSERT INTO worker VALUES(2, 'Bob', 16900);
INSERT INTO worker VALUES(3, 'Charlie', 40000);
INSERT INTO worker VALUES(4, 'Diana', 35650);
INSERT INTO worker VALUES(5, 'Eve', 12000);
INSERT INTO worker VALUES(6, 'Frank', 29990);
INSERT INTO worker VALUES(7, 'Henry', 47670);

-- INSERTs on payment table
INSERT INTO payment VALUES(40000, 49999, 'A');
INSERT INTO payment VALUES(30000, 39999, 'B');
INSERT INTO payment VALUES(20000, 29999, 'C');
INSERT INTO payment VALUES(10000, 19999, 'D');

SELECT * FROM employee;
SELECT * FROM department;
SELECT * FROM professor;
SELECT * FROM worker;
SELECT * FROM payment;

--INNER JOIN
select e.emp_id,e.name,
d.dept_name
from
employee e
JOIN 
DEPARTMENT d
ON e.d_id=d.dept_id;


SELECT D.DEPT_NAME,COUNT(*)
FROM EMPLOYEE E JOIN DEPARTMENT D
ON E.D_ID=D.DEPT_ID
GROUP BY D.DEPT_NAME;

---LEFT JOIN
SELECT E.EMP_ID,E.NAME,
D.DEPT_ID,D.DEPT_NAME
FROM
EMPLOYEE E
LEFT JOIN
DEPARTMENT D
ON E.D_ID=D.DEPT_ID;

--RIGHT JOIN
SELECT E.EMP_ID,E.NAME,
D.DEPT_ID,D.DEPT_NAME
FROM
EMPLOYEE E
RIGHT JOIN 
DEPARTMENT D
ON E.D_ID=D.DEPT_ID;

--FULL OUTER JOIN
SELECT E.EMP_ID,E.NAME,D.DEPT_ID,
D.DEPT_NAME
FROM
EMPLOYEE E
FULL OUTER JOIN
DEPARTMENT D
ON E.D_ID=D.DEPT_ID;


--SELF JOIN
SELECT 
P1.PRO_ID AS PROFESSOR_ID,
P1.NAME AS PROFESSOR_NAME,
P2.PRO_ID AS HOD_ID,
P2.NAME AS HOD_NAME
FROM 
PROFESSOR P1
JOIN 
PROFESSOR P2
ON P1.HOD_ID=P2.PRO_ID;

--THETA JOIN
SELECT W.WORKER_ID,W.NAME,W.SALARY,P.GRADE
FROM
WORKER W JOIN PAYMENT P
ON
W.SALARY >=P.MIN_SALARY
AND
W.SALARY<=P.MAX_SALARY;

