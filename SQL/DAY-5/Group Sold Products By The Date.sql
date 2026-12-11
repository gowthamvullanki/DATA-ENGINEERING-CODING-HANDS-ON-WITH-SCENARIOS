CREATE TABLE Activities (
    sell_date DATE,
    product VARCHAR(100)
);

INSERT INTO Activities (sell_date, product) VALUES
    ('2020-05-30', 'Headphone'),
    ('2020-06-01', 'Pencil'),
    ('2020-06-02', 'Mask'),
    ('2020-05-30', 'Basketball'),
    ('2020-06-01', 'Bible'),
    ('2020-06-02', 'Mask'),
    ('2020-05-30', 'T-Shirt');

 select  * from activities;

 SELECT DISTINCT sell_date, product
    FROM Activities;

WITH UniqueProducts AS (
    SELECT DISTINCT sell_date, product
    FROM Activities
)
SELECT
    sell_date,
    COUNT(*) AS num_sold,
    STRING_AGG(product, ',') WITHIN GROUP (ORDER BY product ASC) AS products
FROM UniqueProducts
GROUP BY sell_date
ORDER BY sell_date;
