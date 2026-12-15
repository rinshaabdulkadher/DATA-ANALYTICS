use stud;

select * from students;


select admission_no 
from students;

select student_name,gurdian_name
from students;


select student_name,fees
from students
where fees  > 95000;


select student_name,course,fees
from students
where course='bba'
and fees >93000;


select student_name from students
where student_name like'a%';


select * from students
where course in('bba','bca');


select student_name
from students
order by student_name ;


select student_name
from students
order by student_name desc;


select * from students
order by fees asc;


select student_name,fees from students
order by student_name desc,fees asc;


select fees,
count(*) as total_students,
sum(fees) as total_fees,
avg(fees) as average_fees,
min(fees) as minimun_fees,
max(fees) as maximum_fees
from students
group by fees;



select student_name,course, avg(fees) as average_fees
from students
group by student_name, course
having avg (fees)>50000;




