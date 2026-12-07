create table employee3(
id int,
salary int);

insert into employee3(id,salary) values 
(1,100),(2,200),(3,300);

select * from employee3;

select max(salary) as 'second highest salary' from employee3
where salary  <(select max(salary) from employee3);

WITH RankedEmp AS (
    SELECT *,
           DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employee3
)
SELECT *
FROM RankedEmp
WHERE rnk = 2;

