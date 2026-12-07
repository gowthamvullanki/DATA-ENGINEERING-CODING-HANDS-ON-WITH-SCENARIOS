--create table employee(
--id int,
--name varchar(50),
--salary int,
--managerid int);
--insert into employee values(1,'joe',700000,3);
--insert into employee values(2,'henry',800000,4);
--insert into employee values(3,'sam',600000,null);
--insert into employee values(4,'max',900000,null);

select * from employee;

select * from employee e
join
employee m
on e.managerid=m.id;

select * from employee e
join
employee m
on e.id=m.managerid;

select e.name from employee e
join
employee m
on e.managerid=m.id
where e.salary>m.salary;

select m.name from employee e
join
employee m
on e.id=m.managerid
where e.salary<m.salary;