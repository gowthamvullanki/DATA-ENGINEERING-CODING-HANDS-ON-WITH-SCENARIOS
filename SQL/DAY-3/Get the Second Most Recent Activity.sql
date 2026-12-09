create table useractivity(
username varchar(30),
activity varchar(30),
startdate date,
enddate date);

insert into useractivity(username,activity,startdate,enddate)
values
('Alice','travel','2020-02-12','2020-02-20'),
('Alice','dancing','2020-02-21','2020-02-23'),
('Alice','travel','2020-02-24','2020-02-28'),
('bob','travel','2020-02-11','2020-02-18')

select * from useractivity;

select username,activity,startdate,enddate,
row_number() over(partition by username order by startdate desc) as rn,
count(*) over(partition by username) as cnt
from useractivity;

;with ranked as(
select username,activity,startdate,enddate,
row_number() over(partition by username order by startdate desc) as rn,
count(*) over(partition by username) as cnt
from useractivity)

select username,activity,startdate,enddate from ranked
where rn=2 or cnt=1;
