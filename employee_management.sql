-- Create table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(40)
);

-- Insert sample data
INSERT INTO Employees (emp_id, name, department, salary, city) VALUES
(1, 'Arjun',  'HR',      40000, 'Bangalore'),
(2, 'Zara',   'Tech',    85000, 'Hyderabad'),
(3, 'Nikhil', 'Tech',    65000, 'Chennai'),
(4, 'Rita',   'Finance', 55000, 'Mumbai'),
(5, 'Dev',    'HR',      38000, 'Bangalore');

-- Query: Employee with highest salary
SELECT 
    name, 
    salary
FROM Employees
ORDER BY salary DESC
LIMIT 1;

-- Query: Average salary per department
SELECT 
    department,
    AVG(salary) AS avg_salary
FROM Employees
GROUP BY department;

-- Query: Tech employees earning more than 70k
SELECT 
    name,
    salary
FROM Employees
WHERE department = 'Tech'
  AND salary > 70000;
