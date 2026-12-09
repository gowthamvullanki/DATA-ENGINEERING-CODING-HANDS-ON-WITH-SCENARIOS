CREATE TABLE Weather (
    id INT,
    recordDate DATE,
    temperature INT
);

INSERT INTO Weather (id, recordDate, temperature) VALUES
(1, '2015-01-01', 10),
(2, '2015-01-02', 25),
(3, '2015-01-03', 20),
(4, '2015-01-04', 30);
select * from weather;

with temp as (
select id,recordDate,temperature,
lag(recordDate) over(order by recordDate) as prev_date,
lag(temperature) over(order by recordDate) as prev_temp
from weather
)
select id from temp
where temperature>prev_temp
and datediff(day,prev_date,recordDate)=1

--Yes—that CTE (temp) exists only for one statement immediately after WITH temp AS (...), and then it disappears. so use 3 temp

SELECT
    id,
    recordDate,
    temperature,
    LAG(recordDate) OVER (ORDER BY recordDate) AS prev_date,
    LAG(temperature) OVER (ORDER BY recordDate) AS prev_temp
INTO #temp
FROM weather;


select * from #temp;

SELECT id
FROM #temp
WHERE temperature > prev_temp
  AND DATEDIFF(day, prev_date, recordDate) = 1;


SELECT id
FROM #temp
WHERE temperature > prev_temp
  AND DATEDIFF(day, prev_date, recordDate) = 1;


