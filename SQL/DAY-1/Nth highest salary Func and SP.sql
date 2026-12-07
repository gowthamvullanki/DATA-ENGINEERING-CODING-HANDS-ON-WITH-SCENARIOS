CREATE TABLE Employee4 (
    id INT PRIMARY KEY,
    salary INT
);

INSERT INTO Employee4 (id, salary) VALUES
(1, 100),
(2, 200),
(3, 300);

select * from employee4;


---### 2. Scalar Function

CREATE FUNCTION dbo.getNthHighestSalary (@N INT)
RETURNS INT
AS
BEGIN
    DECLARE @result INT;

    IF @N < 1
        RETURN NULL;

    WITH RankedSalaries AS (
        SELECT DISTINCT
            salary,
            DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
        FROM Employee4
        WHERE salary IS NOT NULL
    )
    SELECT @result = salary
    FROM RankedSalaries
    WHERE rnk = @N;

    RETURN @result; -- Automatically NULL if no row matches @N
END;




----3. Stored Procedure

CREATE OR ALTER PROCEDURE dbo.sp_getNthHighestSalary
    @N INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @N < 1
    BEGIN
        SELECT CAST(NULL AS INT) AS HighestSalarySP;
        RETURN;
    END;

    WITH RankedSalaries AS (
        SELECT DISTINCT
            salary,
            DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
        FROM dbo.Employee4
        WHERE salary IS NOT NULL
    )
    SELECT salary AS SecondHighestSalarySP
    FROM RankedSalaries
    WHERE rnk = @N;
END;


---**How to call the function:**

SELECT dbo.getNthHighestSalary(2) AS SecondHighestSalaryFunc; -- Returns 200

---**How to call the stored procedure:**

EXEC dbo.sp_getNthHighestSalary @N = 2; -- Returns 200

