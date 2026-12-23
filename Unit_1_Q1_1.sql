DROP TABLE IF EXISTS Enrollment CASCADE;
DROP TABLE IF EXISTS Course CASCADE;
DROP TABLE IF EXISTS Student CASCADE;
DROP TABLE IF EXISTS Department CASCADE;

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    department_id INT REFERENCES Department(department_id)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0),
    department_id INT REFERENCES Department(department_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id),
    course_id INT NOT NULL REFERENCES Course(course_id),
    semester VARCHAR(20),
    grade VARCHAR(2),
    UNIQUE(student_id, course_id, semester)
);

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Mechanical'),
(3, 'Civil');

INSERT INTO Student VALUES
(101, 'Aarav Sharma', 'aarav@example.com', 1),
(102, 'Priya Verma', 'priya@example.com', 2);

INSERT INTO Course VALUES
(201, 'Database Management Systems', 4, 1),
(202, 'Engineering Mechanics', 3, 2);

INSERT INTO Enrollment VALUES
(1, 101, 201, 'Semester 3', 'A'),
(2, 102, 202, 'Semester 3', 'B');

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

CREATE INDEX idx_student_department ON Student(department_id);
