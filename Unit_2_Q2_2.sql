DROP TABLE IF EXISTS Student_Response CASCADE;
DROP TABLE IF EXISTS Question CASCADE;
DROP TABLE IF EXISTS Exam CASCADE;
DROP TABLE IF EXISTS Subject CASCADE;
DROP TABLE IF EXISTS Student CASCADE;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY,
    subject_id INT NOT NULL REFERENCES Subject(subject_id),
    exam_date DATE NOT NULL
);

CREATE TABLE Question (
    question_id INT PRIMARY KEY,
    exam_id INT NOT NULL REFERENCES Exam(exam_id),
    question_text TEXT NOT NULL,
    marks INT NOT NULL CHECK (marks > 0)
);

CREATE TABLE Student_Response (
    student_id INT REFERENCES Student(student_id),
    question_id INT REFERENCES Question(question_id),
    response_text TEXT,
    marks_obtained INT CHECK (marks_obtained >= 0),
    PRIMARY KEY(student_id, question_id)
);

INSERT INTO Student VALUES
(1, 'Aman', 'aman@example.com'),
(2, 'Riya', 'riya@example.com');

INSERT INTO Subject VALUES (10, 'DBMS');
INSERT INTO Exam VALUES (100, 10, '2026-12-22');
INSERT INTO Question VALUES
(1001, 100, 'Define DBMS.', 5),
(1002, 100, 'What is a primary key?', 5);

INSERT INTO Student_Response VALUES
(1, 1001, 'Database Management System', 4),
(1, 1002, 'A key that uniquely identifies a row', 5);

SELECT * FROM Student_Response;
