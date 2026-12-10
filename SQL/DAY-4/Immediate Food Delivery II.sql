
-- 1. Create the table
CREATE TABLE delivery2(
    delivery_id INT,
    customer_id INT,
    order_date DATE,
    customer_pref_delivery_date DATE
);

-- 2. Insert sample data
INSERT INTO delivery2
(delivery_id, customer_id, order_date, customer_pref_delivery_date)
VALUES
    (1, 1, '2019-08-01', '2019-08-02'),
    (2, 2, '2019-08-02', '2019-08-02'),
    (3, 1, '2019-08-11', '2019-08-12'),
    (4, 3, '2019-08-24', '2019-08-24'),
    (5, 3, '2019-08-21', '2019-08-22');

-- 3. Verify the inserted data
SELECT *
FROM delivery2;

SELECT
        customer_id,
        MIN(order_date) AS first_order_date
    FROM delivery2
    GROUP BY customer_id;

-- 4. Find the first order of every customer
;WITH firstOrder AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order_date
    FROM delivery2
    GROUP BY customer_id
)

-- 5. Calculate immediate percentage
SELECT
    CAST(
        SUM(
            CASE
                WHEN d.order_date = d.customer_pref_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS immediate_percentage

FROM delivery2 d

JOIN firstOrder f
    ON d.customer_id = f.customer_id
    AND d.order_date = f.first_order_date;
