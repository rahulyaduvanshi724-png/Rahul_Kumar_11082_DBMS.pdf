DROP TABLE IF EXISTS Enrollment CASCADE;
DROP TABLE IF EXISTS Course CASCADE;
DROP TABLE IF EXISTS Faculty CASCADE;
DROP TABLE IF EXISTS Student CASCADE;
DROP TABLE IF EXISTS Department CASCADE;

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    age INT CHECK (age >= 16),
    department_id INT REFERENCES Department(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    department_id INT REFERENCES Department(department_id),
    faculty_id INT REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id),
    course_id INT NOT NULL REFERENCES Course(course_id),
    semester VARCHAR(20) NOT NULL,
    grade VARCHAR(2),
    UNIQUE(student_id, course_id, semester)
);

INSERT INTO Department VALUES
(1, 'Computer Science'), (2, 'Mechanical'), (3, 'Civil');

INSERT INTO Student VALUES
(101, 'Aarav', 'aarav@example.com', 20, 1),
(102, 'Priya', 'priya@example.com', 19, 1),
(103, 'Rahul', 'rahul@example.com', 21, 2),
(104, 'Neha', 'neha@example.com', 20, 3),
(105, 'Ishita', 'ishita@example.com', 19, 1),
(106, 'Rohan', 'rohan@example.com', 22, 2),
(107, 'Anjali', 'anjali@example.com', 20, 3),
(108, 'Vikas', 'vikas@example.com', 21, 1);

INSERT INTO Faculty VALUES
(201, 'Dr. Sharma', 'sharma@example.com'),
(202, 'Dr. Verma', 'verma@example.com'),
(203, 'Prof. Khan', 'khan@example.com'),
(204, 'Prof. Rao', 'rao@example.com');

INSERT INTO Course VALUES
(301, 'DBMS', 4, 1, 201),
(302, 'Data Structures', 4, 1, 202),
(303, 'Mechanics', 3, 2, 203),
(304, 'Thermodynamics', 3, 2, 203),
(305, 'Surveying', 3, 3, 204),
(306, 'Structural Basics', 4, 3, 204);

INSERT INTO Enrollment VALUES
(1,101,301,'Sem 3','A'), (2,102,301,'Sem 3','B'),
(3,103,303,'Sem 3','A'), (4,104,305,'Sem 3','B'),
(5,105,302,'Sem 3','A'), (6,106,304,'Sem 3','B'),
(7,107,306,'Sem 3','A'), (8,108,301,'Sem 3','B'),
(9,101,302,'Sem 3','A'), (10,102,302,'Sem 3','B'),
(11,103,304,'Sem 3','A'), (12,104,306,'Sem 3','B');

ALTER TABLE Student ADD COLUMN phone VARCHAR(15);
ALTER TABLE Student ALTER COLUMN student_name TYPE VARCHAR(120);

UPDATE Student SET phone = '9876500001' WHERE student_id = 101;
UPDATE Enrollment SET grade = 'A+' WHERE enrollment_id = 1;

INSERT INTO Student VALUES (109, 'Temporary Student', 'temp@example.com', 20, 1, NULL);
DELETE FROM Student WHERE student_id = 109;

SELECT * FROM Department;
SELECT * FROM Student ORDER BY student_id;
SELECT * FROM Faculty;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT 'Students' AS record_type, COUNT(*) FROM Student;
