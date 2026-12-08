create table orders3(
order_number int,
customer_number int);

insert into orders3(order_number,customer_number) values
(1,1),(2,2),(3,3),(4,3);


select * from orders3;

select customer_number from orders3
group by customer_number
order by count(order_number) desc;

SELECT TOP 1 customer_number
FROM dbo.Orders3
GROUP BY customer_number
ORDER BY COUNT(*) DESC;