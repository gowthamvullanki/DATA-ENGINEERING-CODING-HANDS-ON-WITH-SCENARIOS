create table customers2(
id int,
name varchar(50));

insert into customers2 values(1,'joe')
insert into customers2 values(2,'henry')
insert into customers2 values(3,'sam')
insert into customers2 values(4,'max')

create table orders2(
id int,
customerid int)

insert into orders2 values(1,3)
insert into orders2 values(2,1)

select * from customers2;
select * from orders2;


select * from customers2 c
left join orders2 o
on
c.id=o.customerid;

select c.name from customers2 c
left join orders2 o
on
c.id=o.customerid
where o.id is null;