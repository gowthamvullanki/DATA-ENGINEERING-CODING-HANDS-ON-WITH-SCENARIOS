create table enrollments(
student_id int,
course_id int,
grade int);

insert into enrollments(student_id,course_id,grade) values
(2,2,95),
(2,3,95),
(1,1,90),
(1,2,99),
(3,1,80),
(3,2,75),
(3,3,82)

select * from enrollments;

select student_id,Course_id,grade,
rank() over(partition by student_id order by grade desc) as rn
from enrollments;

;with ranked as(
select student_id,Course_id,grade,
rank() over(partition by student_id order by grade desc,course_id asc) as rn
from enrollments)

select student_id,course_id,grade from ranked
where rn=1;