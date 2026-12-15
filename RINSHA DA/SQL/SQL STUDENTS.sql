create database stud;


use stud;




create table students(
admission_no	int primary key,
student_name  	varchar(50),
gurdian_name 	varchar(50),
admission_date 	date,
course          varchar(50),
fees 			decimal(10,2)
);



insert into students values
(1001,'riya','john','2021-06-11','BBA',95000),
(1002,'misan','ahmmed','2021-06-14','bcom',90000),
(1003,'rinsha','abdul','2021-06-15','BBA',95000),
(1004,'muhsina','kadher','2021-06-23','CA',93000),
(1005,'anaha','vijay','2021-06-24','bcom',90000),
(1006,'afeefa','ummar','2021-06-26','bca',98000),
(1007,'manu','surya','2021-07-01','bca',98000),
(1008,'abhijith','prasad','2021-07-03','BBA',95000),
(1009,'zara','muneera','2021-07-11','CA',93000),
(1010,'alib','shefeer','2021-07-20','bcom',90000);


select * from students;






