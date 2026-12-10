-- 1. Create the Customer table
CREATE TABLE Customer (
    customer_id INT,
    name VARCHAR(50),
    visited_on DATE,
    amount INT
);

-- 2. Insert the sample rows from the worksheet
INSERT INTO Customer (customer_id, name, visited_on, amount)
VALUES
    (1, 'Jhon',    '2019-01-01', 100),
    (2, 'Daniel',  '2019-01-02', 110),
    (3, 'Jade',    '2019-01-03', 120),
    (4, 'Khaled',  '2019-01-04', 130),
    (5, 'Winston', '2019-01-05', 110),
    (6, 'Elvis',   '2019-01-06', 140),
    (7, 'Anna',    '2019-01-07', 150);

    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on;


-- 3. Optimal query: single window pass + exact 7-day average
WITH DailyTotal AS (
    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
),
WindowCalc AS (
    SELECT
        visited_on,
        SUM(daily_amount) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS amount,
        COUNT(*) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS cnt
    FROM DailyTotal
)


select * from windowcalc;

;WITH DailyTotal AS (
    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
),WindowCalc2 AS (
    SELECT
        visited_on,
        SUM(daily_amount) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS amount,
        COUNT(*) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS cnt
    FROM DailyTotal
)

SELECT
    visited_on,
    amount,
    CAST(amount * 1.0 / 7 AS DECIMAL(10, 2)) AS average_amount
FROM WindowCalc2
WHERE cnt = 7
ORDER BY visited_on ASC;