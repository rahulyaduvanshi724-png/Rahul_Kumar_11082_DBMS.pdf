DROP TABLE IF EXISTS University_Record CASCADE;
CREATE TABLE University_Record (
    student_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    course_id INT NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT NOT NULL,
    faculty_name VARCHAR(100) NOT NULL,
    grade VARCHAR(2),
    PRIMARY KEY(student_id, course_id)
);

INSERT INTO University_Record VALUES
(1,'Aman',10,'Computer Science',101,'DBMS',501,'Dr. Rao','A'),
(1,'Aman',10,'Computer Science',102,'Java',502,'Dr. Sen','B'),
(2,'Riya',10,'Computer Science',101,'DBMS',501,'Dr. Rao','A'),
(3,'Karan',20,'Mechanical',201,'Mechanics',503,'Dr. Das','B');

SELECT * FROM University_Record;

SELECT student_id, course_id, COUNT(*)
FROM University_Record
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;
