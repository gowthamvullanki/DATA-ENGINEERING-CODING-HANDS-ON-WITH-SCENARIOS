CREATE TABLE dbo.Prices (
    product_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    price INT NOT NULL,
    CONSTRAINT PK_Prices PRIMARY KEY (product_id, start_date, end_date)
);

CREATE TABLE dbo.UnitsSold (
    product_id INT NOT NULL,
    purchase_date DATE NOT NULL,
    units INT NOT NULL
);

INSERT INTO dbo.Prices (product_id, start_date, end_date, price) VALUES
(1, '2019-02-17', '2019-02-28', 5),
(1, '2019-03-01', '2019-03-22', 20),
(2, '2019-02-01', '2019-02-20', 15),
(2, '2019-02-21', '2019-03-31', 30);

INSERT INTO dbo.UnitsSold (product_id, purchase_date, units) VALUES
(1, '2019-02-25', 100),
(1, '2019-03-01', 15),
(2, '2019-02-10', 200),
(2, '2019-03-22', 30);


select * from prices;
select * from unitssold;

SELECT
    p.product_id,
    CAST(
        ROUND(
            SUM(CAST(u.units AS BIGINT) * p.price) * 1.0
            / NULLIF(SUM(CAST(u.units AS BIGINT)), 0),
            2
        ) AS DECIMAL(10, 2)
    ) AS average_price
FROM dbo.Prices p
JOIN dbo.UnitsSold u
    ON p.product_id = u.product_id
   AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;