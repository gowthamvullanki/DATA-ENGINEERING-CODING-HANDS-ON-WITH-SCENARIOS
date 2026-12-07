create table persons(
id int,
email varchar(100));

insert into persons values(1,'a@b.com')
insert into persons values(2,'s@d.com')
insert into persons values(3,'a@b.com')

select * from persons;

select email as Email from persons
group by email
having count(email)>1;