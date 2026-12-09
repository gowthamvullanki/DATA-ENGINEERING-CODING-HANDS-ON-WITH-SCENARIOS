CREATE TABLE Customers3 (
    customer_id INT,
    name VARCHAR(50)
);

CREATE TABLE Orders4 (
    order_id INT,
    order_date DATE,
    customer_id INT
);

INSERT INTO Customers3 (customer_id, name) VALUES
(1, 'Winston'),
(2, 'Jonathan'),
(3, 'Annabelle'),
(4, 'Marwan');

INSERT INTO Orders4 (order_id, order_date, customer_id) VALUES
(1, '2020-07-31', 1),
(2, '2020-07-30', 2),
(3, '2020-08-29', 3),
(4, '2020-07-29', 4),
(5, '2020-06-10', 1),
(6, '2020-08-01', 2),
(7, '2020-08-01', 3);
select * from Customers3;
select * from orders4;

    SELECT
        c.name,
        c.customer_id,
        o.order_id,
        o.order_date,
        ROW_NUMBER() OVER (
            PARTITION BY o.customer_id
            ORDER BY o.order_date DESC, o.order_id DESC
        ) AS rn
    FROM Orders4 o
    JOIN Customers3 c
        ON o.customer_id = c.customer_id;

;WITH RankedOrders AS (
    SELECT
        c.name,
        c.customer_id,
        o.order_id,
        o.order_date,
        ROW_NUMBER() OVER (
            PARTITION BY o.customer_id
            ORDER BY o.order_date DESC, o.order_id DESC
        ) AS rn
    FROM Orders4 o
    JOIN Customers3 c
        ON o.customer_id = c.customer_id
)
SELECT
    name,
    customer_id,
    order_id,
    order_date
FROM RankedOrders
WHERE rn <= 3
ORDER BY name ASC, customer_id ASC, order_date DESC;