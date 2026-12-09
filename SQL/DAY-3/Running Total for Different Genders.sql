create table scores2(
name varchar(30),
gender char(1),
day date,
points int);

insert into scores2(name,gender,day,points) values
('Aron','F','2020-01-01',17),
('Alice','F','2020-01-07',23),
('Bajrang','M','2020-01-07',7),
('Khali','M','2019-12-25',11)

select * from Scores2;

select gender,day,
sum(points) over(partition by gender order by day) as Total
from scores2;