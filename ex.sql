/* 1. Courses in Fall 2009 or Spring 2010 (retain duplicates) */
SELECT course_id FROM section
WHERE semester = 'Fall' AND year = 2009
UNION ALL
SELECT course_id FROM section
WHERE semester = 'Spring' AND year = 2010;

/* 2. Courses in Fall 2009 and Spring 2010 (retain duplicates) */
SELECT course_id FROM section
WHERE semester = 'Fall' AND year = 2009
INTERSECT
SELECT course_id FROM section
WHERE semester = 'Spring' AND year = 2010;

/* 3. Courses in Fall 2009 but not Spring 2010 */
SELECT course_id FROM section
WHERE semester = 'Fall' AND year = 2009
MINUS
SELECT course_id FROM section
WHERE semester = 'Spring' AND year = 2010;

/* 4. Courses for which no student registered */
SELECT c.title
FROM course c
WHERE c.course_id NOT IN (
    SELECT t.course_id
    FROM takes t
    WHERE t.course_id IS NOT NULL
);

/* 5. Courses offered in Fall 2009 and Spring 2010 */
SELECT DISTINCT course_id
FROM section
WHERE semester = 'Fall' AND year = 2009
AND course_id IN (
    SELECT course_id
    FROM section
    WHERE semester = 'Spring' AND year = 2010
);

/* 6. Total number of students taught by instructor 10101 */
SELECT COUNT(DISTINCT t.ID)
FROM teaches te
JOIN takes t
ON te.course_id = t.course_id
AND te.sec_id = t.sec_id
AND te.semester = t.semester
AND te.year = t.year
WHERE te.ID = 10101;

/* 7. Courses in Fall 2009 but not Spring 2010 */
SELECT DISTINCT course_id
FROM section
WHERE semester = 'Fall' AND year = 2009
AND course_id NOT IN (
    SELECT course_id
    FROM section
    WHERE semester = 'Spring' AND year = 2010
);

/* 8. Students having same name as an instructor */
SELECT s.name
FROM student s
WHERE s.name IN (
    SELECT i.name FROM instructor i
);

/* 9. Instructors with salary > some Biology instructor */
SELECT name
FROM instructor
WHERE salary > SOME (
    SELECT salary
    FROM instructor
    WHERE dept_name = 'Biology'
);

/* 10. Instructors with salary > all Biology instructors */
SELECT name
FROM instructor
WHERE salary > ALL (
    SELECT salary
    FROM instructor
    WHERE dept_name = 'Biology'
);

/* 11. Departments with highest average salary */
SELECT dept_name
FROM instructor
GROUP BY dept_name
HAVING AVG(salary) = (
    SELECT MAX(AVG(salary))
    FROM instructor
    GROUP BY dept_name
);

/* 12. Departments with budget < average instructor salary */
SELECT dept_name
FROM department
WHERE budget < (
    SELECT AVG(salary) FROM instructor
);

/* 13. Courses taught in both Fall 2009 and Spring 2010 */
SELECT DISTINCT course_id
FROM teaches
WHERE semester = 'Fall' AND year = 2009
AND EXISTS (
    SELECT 1
    FROM teaches t2
    WHERE t2.course_id = teaches.course_id
    AND t2.semester = 'Spring'
    AND t2.year = 2010
);

/* 14. Students who took all Biology courses */
SELECT s.ID, s.name
FROM student s
WHERE NOT EXISTS (
    SELECT c.course_id
    FROM course c
    WHERE c.dept_name = 'Biology'
    AND NOT EXISTS (
        SELECT t.course_id
        FROM takes t
        WHERE t.ID = s.ID
        AND t.course_id = c.course_id
    )
);

/* 15. Courses offered at most once in 2009 */
SELECT course_id
FROM section
WHERE year = 2009
GROUP BY course_id
HAVING COUNT(*) <= 1;

/* 16. Students who opted at least two CSE courses */
SELECT s.ID, s.name
FROM student s
JOIN takes t ON s.ID = t.ID
JOIN course c ON t.course_id = c.course_id
WHERE c.dept_name = 'CSE'
GROUP BY s.ID, s.name
HAVING COUNT(DISTINCT t.course_id) >= 2;

/* 17. Avg instructor salary of departments with avg > 42000 */
SELECT dept_name, avg_salary
FROM (
    SELECT dept_name, AVG(salary) avg_salary
    FROM instructor
    GROUP BY dept_name
)
WHERE avg_salary > 42000;

/* 18. View: Physics courses Fall 2009 with room details */
CREATE OR REPLACE VIEW all_courses AS
SELECT c.course_id, c.title, s.building, s.room_number
FROM course c
JOIN section s ON c.course_id = s.course_id
WHERE c.dept_name = 'Physics'
AND s.semester = 'Fall'
AND s.year = 2009;

/* 19. Select from all_courses */
SELECT * FROM all_courses;

/* 20. View: department total salary */
CREATE OR REPLACE VIEW department_total_salary AS
SELECT dept_name, SUM(salary) total_salary
FROM instructor
GROUP BY dept_name;
