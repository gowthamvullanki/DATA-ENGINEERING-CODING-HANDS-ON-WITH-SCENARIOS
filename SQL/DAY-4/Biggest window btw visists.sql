-- 1. Create the UserVisits table
CREATE TABLE UserVisits (
    user_id INT,
    visit_date DATE
);

-- 2. Insert the sample rows from the worksheet
INSERT INTO UserVisits (user_id, visit_date)
VALUES
    (1, '2020-11-28'),
    (1, '2020-10-20'),
    (1, '2020-12-03'),
    (2, '2020-10-05'),
    (2, '2020-12-09'),
    (3, '2020-11-11');

select * from userVisits;

select user_id,visit_date,
lead(visit_date,1,'2021-01-01') over(partition by user_id order by visit_date) 
as next_visit from userVisits;

with visits as(
select user_id,visit_date,
lead(visit_date,1,'2021-01-01') over(partition by user_id order by visit_date) 
as next_visit from userVisits)

select user_id,datediff(day,visit_date,next_visit) as diff from visits;

with visits as(
select user_id,visit_date,
lead(visit_date,1,'2021-01-01') over(partition by user_id order by visit_date) 
as next_visit from userVisits)

select user_id,max(datediff(day,visit_date,next_visit)) as diff from visits
group by user_id
order by user_id;