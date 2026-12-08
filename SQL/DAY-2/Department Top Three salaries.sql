CREATE TABLE dbo.Department2 (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE dbo.Employee5 (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    departmentId INT FOREIGN KEY REFERENCES dbo.Department2(id)
);

INSERT INTO dbo.Department2 (id, name) VALUES
(1, 'IT'),
(2, 'Sales');

INSERT INTO dbo.Employee5 (id, name, salary, departmentId) VALUES
(1, 'Joe', 85000, 1),
(2, 'Henry', 80000, 2),
(3, 'Sam', 60000, 2),
(4, 'Max', 90000, 1),
(5, 'Janet', 69000, 1),
(6, 'Randy', 85000, 1),
(7, 'Will', 70000, 1);

With rankedsalaries as(
select d.name as department,
       e.name as employee,
       e.salary as salary,
       dense_rank() over(partition by e.departmentid order by e.salary desc) as rnk
       from employee5 e
       join 
       department2 d
       on e.departmentid=d.id)

select department,employee,salary from rankedsalaries
where rnk<=3;