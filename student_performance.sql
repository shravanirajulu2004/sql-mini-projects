


--Create table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(50),
    marks INT,
    attendance FLOAT
);

--Insert sample data
INSERT INTO Students (student_id, name, course, marks, attendance) VALUES
(1, 'Aarav',  'Maths',    85, 92.5),
(2, 'Diya',   'Science',  78, 88.0),
(3, 'Rohan',  'Maths',    92, 95.2),
(4, 'Meera',  'English',  67, 80.5),
(5, 'Karthik','Science',  56, 72.0);

--Query: Top performers (marks > 80)
SELECT 
    name, 
    course, 
    marks
FROM Students
WHERE marks > 80;

--Query: Average marks per course
SELECT 
    course, 
    AVG(marks) AS avg_marks
FROM Students
GROUP BY course;

--Query: Students with low attendance (< 85%)
SELECT 
    name, 
    attendance
FROM Students
WHERE attendance < 85;

--6. Query: Rank students by marks (highest first)
SELECT 
    name,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS rank_position
FROM Students;
