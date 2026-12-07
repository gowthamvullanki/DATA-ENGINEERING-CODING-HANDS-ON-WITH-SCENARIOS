create table world(
name varchar(50),
continent varchar(50),
area int,
population int,
gdp int);

insert into world values('Afghanistan','Asia',652230,25500100,20343000)
insert into world values('Albania','europe',28748,2831741,12960000)
insert into world values('Algeria','Africa',2381741,3700000,188681000)

update world
set population=37100000
where population=3700000;

select * from world;

select name,population,area from world
where area>=3000000
or population >=25000000;