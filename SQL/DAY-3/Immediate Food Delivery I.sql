--CREATE TABLE Delivery (
    delivery_id INT,
    customer_id INT,
    order_date DATE,
    customer_pref_delivery_date DATE
);

INSERT INTO Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) VALUES
(1, 1, '2019-08-01', '2019-08-02'),
(2, 5, '2019-08-02', '2019-08-02'),
(3, 1, '2019-08-11', '2019-08-11'),
(4, 3, '2019-08-24', '2019-08-26'),
(5, 4, '2019-08-21', '2019-08-22');

select * from delivery;

select sum(case when order_date=customer_pref_delivery_date then 1
           else 0
           end)*100.0/count(*) as per from delivery;

SELECT
    CAST(
        ROUND(
            100.0 * SUM(CASE WHEN order_date = customer_pref_delivery_date THEN 1 ELSE 0 END) / COUNT(*),
            2
        ) AS DECIMAL(5, 2)
    ) AS immediate_percentage
FROM Delivery;

