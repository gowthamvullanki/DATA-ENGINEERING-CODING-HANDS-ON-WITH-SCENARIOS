CREATE TABLE employee6 (
    Id INT,
    Month INT,
    Salary INT
);

INSERT INTO employee6 (Id, Month, Salary) VALUES
(1, 1, 20),
(2, 1, 20),
(1, 2, 30),
(2, 2, 30),
(3, 2, 40),
(1, 3, 40),
(3, 3, 60),
(1, 4, 60),
(3, 4, 70);

select * from employee6;

SELECT
        Id,
        Month,salary,
        SUM(Salary) OVER (
            PARTITION BY Id
            ORDER BY Month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS Salary
    FROM employee6

SELECT
        Id,
        Month,salary,
        SUM(Salary) OVER (
            PARTITION BY Id
            ORDER BY Month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS Salary,
                ROW_NUMBER() OVER (
            PARTITION BY Id
            ORDER BY Month DESC
        ) AS rn
    FROM employee6;


;WITH RankedSalary AS (
    SELECT
        Id,
        Month,
        SUM(Salary) OVER (
            PARTITION BY Id
            ORDER BY Month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS Salary,
        ROW_NUMBER() OVER (
            PARTITION BY Id
            ORDER BY Month DESC
        ) AS rn
    FROM employee6
)
SELECT
    Id,
    Month,
    Salary
FROM RankedSalary
WHERE rn > 1
ORDER BY Id ASC, Month DESC;




