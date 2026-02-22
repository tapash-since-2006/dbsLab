/* ============================= */
/* GROUP BY QUERIES */
/* ============================= */

/* 1. Find the number of students in each course */
SELECT course_id, COUNT(DISTINCT id) AS student_count
FROM takes
GROUP BY course_id;


/* 2. Find those departments where the average number of students are greater than 10 */
SELECT dept_name, COUNT(*) AS total_students
FROM student
GROUP BY dept_name
HAVING COUNT(*) > 10;



/* 3. Find the total number of courses in each department */
SELECT dept_name, COUNT(*) AS total_courses
FROM course
GROUP BY dept_name;


/* 4. Find department names and average salaries where avg salary > 42000 */
SELECT dept_name, AVG(salary) AS avg_salary
FROM instructor
GROUP BY dept_name
HAVING AVG(salary) > 42000;


/* 5. Find enrolment of each section offered in Spring 2009 */
SELECT course_id, sec_id, COUNT(id) AS enrolment
FROM takes
WHERE semester = 'Spring' AND year = 2009
GROUP BY course_id, sec_id;


/* ============================= */
/* ORDER BY QUERIES */
/* ============================= */

/* 6. List courses with prerequisite courses ordered by course_id ASC */
SELECT course_id, prereq_id
FROM prereq
ORDER BY course_id ASC;


/* 7. Display instructors sorted by salary DESC */
SELECT *
FROM instructor
ORDER BY salary DESC;


/* ============================= */
/* DERIVED RELATIONS */
/* ============================= */

/* 8. Find maximum total salary across departments */
SELECT MAX(total_salary) AS max_total_salary
FROM (
    SELECT dept_name, SUM(salary) AS total_salary
    FROM instructor
    GROUP BY dept_name
);


/* 9. Average instructor salaries where dept avg salary > 42000 */
SELECT *
FROM (
    SELECT dept_name, AVG(salary) AS avg_salary
    FROM instructor
    GROUP BY dept_name
)
WHERE avg_salary > 42000;


/* 10. Sections with maximum enrolment in Spring 2010 */
SELECT course_id, sec_id
FROM takes
WHERE semester='Spring' AND year=2010
GROUP BY course_id, sec_id
HAVING COUNT(*) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) cnt
        FROM takes
        WHERE semester='Spring' AND year=2010
        GROUP BY course_id, sec_id
    )
);


/* 11. Instructors who teach all students from CSE department */
SELECT DISTINCT t.id
FROM teaches t
WHERE NOT EXISTS (
    SELECT id
    FROM student
    WHERE dept_name = 'CSE'
    MINUS
    SELECT takes.id
    FROM takes
    WHERE takes.course_id = t.course_id
);


/* 12. Avg salary where avg salary > 50000 AND instructors > 5 */
SELECT dept_name, AVG(salary)
FROM instructor
GROUP BY dept_name
HAVING AVG(salary) > 50000
AND COUNT(*) > 5;


/* ============================= */
/* WITH CLAUSE */
/* ============================= */

/* 13. Departments with maximum budget */
WITH max_budget AS (
    SELECT MAX(budget) AS mb FROM department
)
SELECT *
FROM department
WHERE budget = (SELECT mb FROM max_budget);


/* 14. Departments where total salary > avg total salary of all departments */
WITH dept_tot AS (
    SELECT dept_name, SUM(salary) AS total_sal
    FROM instructor
    GROUP BY dept_name
),
avg_tot AS (
    SELECT AVG(total_sal) AS avg_sal FROM dept_tot
)
SELECT dept_name
FROM dept_tot
WHERE total_sal > (SELECT avg_sal FROM avg_tot);


/* ============================= */
/* TRANSACTION CONTROL */
/* ============================= */

/* 15. Transfer students from CSE to IT */
SAVEPOINT before_transfer;

UPDATE student
SET dept_name = 'IT'
WHERE dept_name = 'CSE';

/* If needed */
ROLLBACK TO before_transfer;


/* 16. Increase salaries */
SAVEPOINT before_raise;

UPDATE instructor
SET salary = salary * 1.03
WHERE salary > 100000;

UPDATE instructor
SET salary = salary * 1.05
WHERE salary <= 100000;

