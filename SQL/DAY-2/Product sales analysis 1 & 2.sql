CREATE TABLE dbo.Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL
);

CREATE TABLE dbo.Sales (
    sale_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    [year] INT NOT NULL,
    quantity INT NOT NULL,
    price INT NOT NULL,
    CONSTRAINT FK_Sales_Product
        FOREIGN KEY (product_id) REFERENCES dbo.Product(product_id)
);

INSERT INTO dbo.Product (product_id, product_name) VALUES
(100, 'Nokia'),
(200, 'Apple'),
(300, 'Samsung');

INSERT INTO dbo.Sales (sale_id, product_id, [year], quantity, price) VALUES
(1, 100, 2008, 10, 5000),
(2, 100, 2009, 12, 5000),
(7, 200, 2011, 15, 9000);

select * from product;
select * from sales;

--SQL query that reports the product_name, year, and price for each sale_id in the Sales table.

select p.product_name,s.year,s.price from product p
join sales s
on
p.product_id=s.product_id;

--SQL query that reports the total quantity sold for every product id.

SELECT
    product_id,
    SUM(quantity) AS total_quantity
FROM dbo.Sales
GROUP BY product_id;