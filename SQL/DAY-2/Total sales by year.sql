CREATE TABLE dbo.product3 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL
);

CREATE TABLE dbo.sale3 (
    product_id INT NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    average_daily_sales INT NOT NULL,
    CONSTRAINT FK_sale3_product3
        FOREIGN KEY (product_id) REFERENCES dbo.product3(product_id)
);

INSERT INTO dbo.product3 (product_id, product_name) VALUES
(1, 'LC Phone'),
(2, 'LC T-Shirt'),
(3, 'LC Keychain');

INSERT INTO dbo.sale3 (product_id, period_start, period_end, average_daily_sales) VALUES
(1, '2019-01-25', '2019-02-28', 100),
(2, '2018-12-01', '2020-01-01', 10),
(3, '2019-12-01', '2020-01-31', 1);

select * from sale3;
select * from product3;
;WITH Years AS (
    SELECT 2018 AS yr
    UNION ALL
    SELECT yr + 1
    FROM Years
    WHERE yr < 2020
),
Bounds AS (
    SELECT
        yr,
        CAST(CONCAT(yr, '-01-01') AS DATE) AS yr_start,
        CAST(CONCAT(yr, '-12-31') AS DATE) AS yr_end
    FROM Years
)
SELECT
    p.product_id,
    p.product_name,
    CAST(b.yr AS VARCHAR(4)) AS report_year,
    SUM(
        (DATEDIFF(
            DAY,
            CASE WHEN s.period_start > b.yr_start THEN s.period_start ELSE b.yr_start END,
            CASE WHEN s.period_end   < b.yr_end   THEN s.period_end   ELSE b.yr_end   END
        ) + 1) * s.average_daily_sales
    ) AS total_amount
FROM dbo.sale3 s
JOIN dbo.product3 p
    ON p.product_id = s.product_id
JOIN Bounds b
    ON s.period_start <= b.yr_end
   AND s.period_end   >= b.yr_start
GROUP BY
    p.product_id,
    p.product_name,
    b.yr
ORDER BY
    p.product_id,
    b.yr
OPTION (MAXRECURSION 100);