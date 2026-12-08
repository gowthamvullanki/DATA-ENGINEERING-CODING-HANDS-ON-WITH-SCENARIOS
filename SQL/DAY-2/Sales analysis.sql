create table product2(
p_id int,
p_name varchar(30),
unit_price int);

create table sales2(
s_id int,
p_id int,
b_id int,
i_date date,
qty int,
price int);

insert into product2(p_id,p_name,unit_price) values
(1,'s8',1000),(2,'g4',800),(3,'iphone',1400);

insert into sales2(s_id,p_id,b_id,i_date,qty,price) values
(1,1,1,'2019-01-21',2,2000),
(1,2,2,'2019-02-17',1,800),
(2,2,3,'2019-06-02',1,800),
(3,3,4,'2019-05-13',2,2800)

select * from product2;
select * from sales2;

select  s_id,sum(price) from sales2
group by s_id
order by sum(price) desc;

WITH SellerTotals AS (
    SELECT
        s_id,
        SUM(price) AS total_price,
        DENSE_RANK() OVER (ORDER BY SUM(price) DESC) AS rnk
    FROM dbo.sales2
    GROUP BY s_id
)
SELECT
    s_id,
    total_price
FROM SellerTotals
WHERE rnk = 1;