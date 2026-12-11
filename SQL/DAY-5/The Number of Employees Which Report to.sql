CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    reports_to INT NULL,
    age INT NOT NULL
);

INSERT INTO Employees (employee_id, name, reports_to, age) VALUES
    (9, 'Hercy', NULL, 43),
    (6, 'Alice', 9, 41),
    (4, 'Bob', 9, 36),
    (2, 'Winston', NULL, 37);

select * from employees;

SELECT
    mgr.employee_id,
    mgr.name,
    COUNT(emp.employee_id) AS reports_count,
    CAST(ROUND(AVG(CAST(emp.age AS FLOAT)), 0) AS INT) AS average_age
FROM Employees mgr
INNER JOIN Employees emp
    ON mgr.employee_id = emp.reports_to
GROUP BY mgr.employee_id, mgr.name
ORDER BY mgr.employee_id ASC;