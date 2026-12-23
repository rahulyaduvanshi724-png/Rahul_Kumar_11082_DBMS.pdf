DROP TABLE IF EXISTS Interview CASCADE;
DROP TABLE IF EXISTS Application CASCADE;
DROP TABLE IF EXISTS Job CASCADE;
DROP TABLE IF EXISTS Company CASCADE;
DROP TABLE IF EXISTS Student CASCADE;
DROP TABLE IF EXISTS Department CASCADE;

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    skills TEXT[],
    date_of_birth DATE,
    department_id INT NOT NULL REFERENCES Department(department_id)
);

CREATE TABLE Company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE Job (
    job_id INT PRIMARY KEY,
    company_id INT NOT NULL REFERENCES Company(company_id),
    job_title VARCHAR(100) NOT NULL,
    package_lpa NUMERIC(6,2) CHECK (package_lpa >= 0)
);

CREATE TABLE Application (
    application_id INT PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id),
    job_id INT NOT NULL REFERENCES Job(job_id),
    application_date DATE DEFAULT CURRENT_DATE,
    application_status VARCHAR(20) DEFAULT 'Applied',
    UNIQUE(student_id, job_id)
);

CREATE TABLE Interview (
    interview_id INT PRIMARY KEY,
    application_id INT NOT NULL REFERENCES Application(application_id),
    interview_date TIMESTAMP NOT NULL,
    interview_round VARCHAR(50),
    result VARCHAR(20)
);

INSERT INTO Department VALUES
(1, 'Computer Science'), (2, 'Information Technology');

INSERT INTO Student VALUES
(101, 'Kunal', 'Mandle', 'kunal@example.com', ARRAY['SQL','Python'], '2006-01-10', 1),
(102, 'Asha', 'Verma', 'asha@example.com', ARRAY['Java','DBMS'], '2005-07-15', 2);

INSERT INTO Company VALUES
(1, 'Tech Solutions', 'Raipur'),
(2, 'Data Systems', 'Bhilai');

INSERT INTO Job VALUES
(11, 1, 'Junior Developer', 4.50),
(12, 2, 'Data Analyst Trainee', 3.80);

INSERT INTO Application VALUES
(1001, 101, 11, CURRENT_DATE, 'Applied'),
(1002, 102, 12, CURRENT_DATE, 'Shortlisted');

INSERT INTO Interview VALUES
(5001, 1002, CURRENT_TIMESTAMP + INTERVAL '2 days', 'Technical', 'Pending');

SELECT s.student_id, s.first_name, d.department_name,
       j.job_title, c.company_name, a.application_status
FROM Application a
JOIN Student s ON s.student_id = a.student_id
JOIN Department d ON d.department_id = s.department_id
JOIN Job j ON j.job_id = a.job_id
JOIN Company c ON c.company_id = j.company_id;
