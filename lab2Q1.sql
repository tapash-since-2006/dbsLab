
create table employee(
  empNo number primary key,
  empName VARCHAR2(50) not null,
  gender VARCHAR2(1) constraint genderCheck check (gender in ('M', 'F')),
  salary number(10,2) not null,
  address VARCHAR2(100) not null,
  Dno number
);


create table department(
  deptNo number primary key,
  deptName VARCHAR2(50) not null unique,
  location VARCHAR2(100)
);

alter table employee
add constraint fk_dept foreign key (Dno) references department (deptNo);

alter table employee
drop constraint fk_dept;

alter table employee
add constraint fk_dept foreign key (Dno) references department (deptNo)
on delete cascade;

alter table employee
modify salary number(10,2) default 40000;

alter table employee
add DOB date;

INSERT INTO department (deptNo, deptName, location) VALUES (101, 'HR', 'New Delhi');
INSERT INTO department (deptNo, deptName, location) VALUES (102, 'Finance', 'Mumbai');
INSERT INTO department (deptNo, deptName, location) VALUES (103, 'IT', 'Bangalore');

set linesize 300;

INSERT INTO employee (empNo, empName, gender, salary, address, Dno, DOB)
VALUES (1001, 'Tapash Upadhyay', 'M', 50000, 'Hyderabad', 103, TO_DATE('12-05-1998','DD-MM-YYYY'));

INSERT INTO employee (empNo, empName, gender, salary, address, Dno, DOB)
VALUES (1002, 'Anita Sharma', 'F', 60000, 'Bangalore', 102, TO_DATE('23-11-1995','DD-MM-YYYY'));

INSERT INTO employee (empNo, empName, gender, salary, address, Dno, DOB)
VALUES (1009, 'Anjali Sharma', 'F', 60000, 'Kathmandu', 102, TO_DATE('15-07-1996','DD-MM-YYYY'));

INSERT INTO employee (empNo, empName, gender, salary, address, Dno, DOB)
VALUES (1003, 'Rohan Singh', 'M', 55000, 'Mumbai', 102, TO_DATE('08-03-1997','DD-MM-YYYY'));

INSERT INTO employee (empNo, empName, gender, salary, address, Dno, DOB)
VALUES (1004, 'Priya Mehta', 'F', 48000, 'Delhi', 101, TO_DATE('30-09-1999','DD-MM-YYYY'));

INSERT INTO employee (empNo, empName, gender, salary, address, Dno, DOB)
VALUES (1005, 'Amit Verma', 'M', 52000, 'Chennai', 103, TO_DATE('18-12-1998','DD-MM-YYYY'));


-- select * from employee;

-- 1)
-- -- to display the name of the department that consists of atleast one female
-- -- along with the count in each of the department

-- select d.deptName, count(*) as count
-- from employee e
-- join department d
-- on e.Dno=d.deptNo
-- where e.gender='F'
-- group by d.deptName;


-- 2)
-- to display the name of the department that consists of no female
-- what we can do is find the department with atleast on female and than remove IT

-- select d.deptName
-- from department d
-- where d.deptName not in(
--   select distinct d.deptName
--   from employee e
--   join department d
--   on e.Dno=d.deptNo
--   where e.gender='F'
-- );

-- SELECT empNo, empName,
--       TO_CHAR(DOB,'DD-MON-YYYY') AS "DOB_DD-MON-YYYY",
--       TO_CHAR(DOB,'DD-MON-YY')   AS "DOB_DD-MON-YY",
--       TO_CHAR(DOB,'DD-MM-YY')    AS "DOB_DD-MM-YY"
-- FROM employee;



-- SELECT empName,
--       TO_CHAR(DOB, 'YYYY') AS "YEAR",
--       TO_CHAR(DOB, 'YYYY') AS "Year",
--       TO_CHAR(DOB, 'YYYY') AS "year"
-- FROM employee;


-- alter table employee
-- add constraint check_salary_VALUE check (salary>5000);
























































































