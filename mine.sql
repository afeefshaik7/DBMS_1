drop table student;
create table student(roll_no number,name varchar2(50),age number);
insert into student values(513,'afeef',18);
select * from student;--* means it select all the columns and displays
desc users;
drop table employee;
CREATE TABLE employee(
    id NUMBER,
    name VARCHAR2(50),
    salary  NUMBER(7, 2),
    doj DATE
);
-- DML command to insert the data
INSERT INTO employee VALUES(1, 'Alice', 56000.50, '10-JUL-25');
INSERT INTO employee VALUES(2, 'Bob', 45000.12, TO_DATE('10-08-2024', 'DD-MM-YYYY'));
select * from employee;

drop table users;
CREATE TABLE users(
    u_id NUMBER,
    u_name VARCHAR2(50),
    email_id VARCHAR2(100),
    user_since DATE
);
INSERT INTO users(u_id, u_name) VALUES(1, 'Alice');
INSERT INTO users(u_id, u_name) VALUES(2, 'Bob');
SELECT * FROM users;

UPDATE users SET email_id = 'alice@gmail.com';
delete users where u_id=1;

