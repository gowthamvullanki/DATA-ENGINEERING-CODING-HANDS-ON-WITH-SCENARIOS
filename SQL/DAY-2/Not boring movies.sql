create table cinema(
id int,
movie varchar(30),
description varchar(30),
rating decimal(2,1))

insert into cinema(id,movie,description,rating)
values
(1,'war','great 3D',8.9),
(2,'science','friction',8.5),
(3,'irish','boring',6.2),
(4,'ice song','fantacy',8.6),
(5,'house card','interesting',9.1)

select * from cinema;

-- SQL query to report the movies with an odd-numbered ID and a description that is not "boring".

select id,movie,description,rating from cinema
where id%2=1 and description!='boring'
order by rating desc;

