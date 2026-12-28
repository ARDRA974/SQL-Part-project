use  College_Management;
SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;
SELECT * FROM Enrollments;
update students set city="wayanad" where student_name ="arjun";
set sql_safe_updates=0;
update students set marks=72 where student_name="fahad";
update enrollments set status="completed" where student_id=103;
delete from enrollments where enrollment_id=321;
insert into students (student_id,student_name,age,gender,city,marks,dept_id)values(117,"adithya",22,"male","kannur",86,1);
alter table students add column email varchar(100);
alter table students modify column age tinyint;
alter table departments rename column location to campus_location;
alter table students modify column email varchar(100) unique;
create table student_backup as select*from students;
select*from student_backup;
select*from students where marks>75;
select student_name,marks from students where marks>80 and gender="female";
select dept_id,avg(marks) from students group by dept_id;
select dept_id,avg(marks) from students where marks>75 group by dept_id  ;
select*from students order by marks desc;
select dept_id,student_name from students ;
select students.student_name,departments.dept_name from students join departments on students.dept_id=departments.dept_id;
SELECT Departments.Dept_Name, Courses.Course_Name
FROM Departments
LEFT JOIN Courses
ON Departments.Dept_ID = Courses.Dept_ID

UNION

SELECT Departments.Dept_Name, Courses.Course_Name
FROM Departments
RIGHT JOIN Courses
ON Departments.Dept_ID = Courses.Dept_ID;
select *from students student_name where marks>(select avg(marks) from students);
select student_name from students where dept_id in (select dept_id from courses);
truncate table student_backup;
drop table student_backup;