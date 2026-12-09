CREATE TABLE Products4 (
    product_id INT,
    product_name VARCHAR(50)
);

CREATE TABLE Orders5 (
    order_id INT,
    order_date DATE,
    product_id INT
);

INSERT INTO Products4 (product_id, product_name) VALUES
(1, 'keyboard'),
(2, 'mouse'),
(3, 'screen');

INSERT INTO Orders5 (order_id, order_date, product_id) VALUES
(1, '2020-08-01', 1),
(2, '2020-08-02', 2),
(3, '2020-08-03', 3),
(4, '2020-08-16', 1),
(5, '2020-03-01', 1);

select * from products4;
select * from orders5;

WITH Ranked AS (
    SELECT
        p.product_name,
        p.product_id,
        o.order_id,
        o.order_date,
        RANK() OVER (
            PARTITION BY p.product_id
            ORDER BY o.order_date DESC
        ) AS rnk
    FROM Products4 p
    JOIN Orders5 o
        ON p.product_id = o.product_id
)
SELECT
    product_name,
    product_id,
    order_id,
    order_date
FROM Ranked
WHERE rnk = 1
ORDER BY product_name ASC, product_id ASC;