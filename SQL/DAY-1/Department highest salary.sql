CREATE TABLE Department (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee2 (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    departmentId INT FOREIGN KEY REFERENCES Department(id)
);

INSERT INTO Department (id, name) VALUES
(1, 'IT'),
(2, 'Sales');

INSERT INTO Employee2 (id, name, salary, departmentId) VALUES
(1, 'Joe', 70000, 1),
(2, 'Jim', 90000, 1),
(3, 'Henry', 80000, 2),
(4, 'Sam', 60000, 2),
(5, 'Max', 90000, 1);

select * from Employee2;
select * from department;

WITH RankedSalaries AS (
    SELECT
        d.name AS dept_name,
        e.name AS emp_name,
        e.salary,
        RANK() OVER (
            PARTITION BY e.departmentid
            ORDER BY e.salary DESC
        ) AS rnk
    FROM employee2 e
    JOIN department d
        ON e.departmentid = d.id
)
SELECT
    dept_name,
    emp_name,
    salary
FROM RankedSalaries
WHERE rnk = 1;
