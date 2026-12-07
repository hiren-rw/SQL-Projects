show databases;
create database final_pr;
use final_pr;

############################################################################################
-- 1. CRUD Operation on all Tables

# Departments Table
create table Departments (
    DepartmentID int primary key,
    DepartmentName varchar(50)
);

insert into Departments values
(1, "Computer Science"),
(2, "Mathematics"),
(3, "Physics"),
(4, "Chemistry"),
(5, "Statistics");

select *from departments;

# Student Table
create table Students(
	StudentID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Email varchar(50),
    BirthDate date,
    EnrollmentDate date
);

insert into students values
(1, "John", "Doe", "john.doe@email.com", "2000-01-15", "2022-08-01"),
(2, "Jane", "Smith", "jane.smith@email.com", "1999-05-25", "2021-08-01"),
(3, "Rahul", "Mehta", "rahul.mehta@email.com", "2001-03-10", "2023-07-15"),
(4, "Priya", "Shah", "priya.shah@email.com", "2002-11-20", "2024-08-01"),
(5, "Amit", "Patel", "amit.patel@email.com", "2000-07-07", "2020-08-01");

select *from students;

# Courses Table
create table Courses (
    CourseID int primary key,
    CourseName varchar(50),
    DepartmentID int,
    Credits int,
    foreign key (departmentid) references departments(departmentid)
);

insert into courses values
(101, "Introduction To SQL", 1, 3),
(102, "Data Structures", 2, 4),
(103, "Calculus", 2, 4),
(104, "Linear Algebra", 2, 3),
(105, "Python Programming", 1, 4);

select *from courses;

# Instructors Table
create table Instructors (
    Instructorid int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Email varchar(50),
    DepartmentID int,
    Salary decimal(10, 2),
    foreign key (departmentid) references departments(departmentid)
);

insert into instructors values
(1, "Alice", "Johnson", "alice.johnson@univ.com", 1, 75000.00),
(2, "Bob", "Lee", "bob.lee@univ.com", 2, 68000.00),
(3, "Carol", "White", "carol.white@univ.com", 1, 82000.00),
(4, "David", "Brown", "david.brown@univ.com", 3, 71000.00),
(5, "Emma", "Davis", "emma.davis@univ.com", 2, 64000.00);

select *from instructors;

# Enrollments Table
create table Enrollments (
    EnrollmentID int primary key,
    StudentID int,
    CourseID int,
    EnrollmentDate date,
    foreign key (studentid) references students(studentid),
    foreign key (courseid) references courses(courseid)
);

insert into enrollments values
(1, 1, 101, "2022-08-01"),
(2, 2, 102, "2021-08-01"),
(3, 3, 101, "2023-07-15"),
(4, 3, 102, "2023-07-15"),
(5, 4, 103, "2024-08-01");

select *from enrollments;

# UPDATE
update departments set departmentname = "applied physics" where departmentid = 3;
update students set email = "john.doe@gmail.com" where studentid = 1;
update courses set credits = 5 where courseid = 105;
update instructors set salary = 78000.00 where instructorid = 1;
update enrollments set enrollmentdate = "2022-08-05" where enrollmentid = 1;

-- restore updated values so the sample data stays as given
update departments set departmentname = "physics" where departmentid = 3;
update students set email = "john.doe@email.com" where studentid = 1;
update courses set credits = 4 where courseid = 105;
update instructors set salary = 75000.00 where instructorid = 1;
update enrollments set enrollmentdate = "2022-08-01" where enrollmentid = 1;

# DELETE
insert into departments values (6, "biology");
insert into students values (6, "temp", "student", "temp@email.com", "2001-01-01", "2024-01-01");
insert into courses values (106, "temp course", 6, 2);
insert into instructors values (6, "temp", "instructor", "temp@univ.com", 6, 50000.00);
insert into enrollments values (6, 6, 106, "2024-01-01");

delete from enrollments where enrollmentid = 6;
delete from instructors where instructorid = 6;
delete from courses where courseid = 106;
delete from students where studentid = 6;
delete from departments where departmentid = 6;


-- 2. retrieve students who enrolled after 2022
select *from students where year(enrollmentdate) > 2022;

-- 3. courses offered by the mathematics department (limit 5)
select c.courseid, c.coursename, c.credits
from courses c join departments d
on c.departmentid = d.departmentid
where d.departmentname = "Mathematics"
limit 5;

-- 4. number of students enrolled in each course,only courses with more than 5 students
select courseid, count(studentid) as total_students
from enrollments
group by courseid
having count(studentid) > 5;

-- 5. students enrolled in both introduction to sql and data structures
select s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename in ("introduction to sql", "data structures")
group by s.studentid, s.firstname, s.lastname
having count(distinct c.coursename) = 2;

-- 6. students enrolled in either introduction to sql or data structures
select distinct s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename = "introduction to sql"
   or c.coursename = "data structures";
   
-- 7. average number of credits for all courses
select avg(credits) as average_credits from courses;

-- 8. maximum salary of instructors in the computer science department
select max(i.salary) as max_salary
from instructors i
join departments d on i.departmentid = d.departmentid
where d.departmentname = "computer science";

-- 9. number of students enrolled in each department
select d.departmentname, count(distinct e.studentid) as total_students
from departments d
left join courses c on d.departmentid = c.departmentid
left join enrollments e on c.courseid = e.courseid
group by d.departmentid, d.departmentname;

-- 10. inner join: students and their corresponding courses
select s.studentid, s.firstname, s.lastname, c.coursename
from students s
inner join enrollments e on s.studentid = e.studentid
inner join courses c on e.courseid = c.courseid;

-- 11. left join: all students and their corresponding courses, if any
select s.studentid, s.firstname, s.lastname, c.coursename
from students s
left join enrollments e on s.studentid = e.studentid
left join courses c on e.courseid = c.courseid;

-- 12. subquery: students enrolled in courses that have more than 10 students
select *
from students
where studentid in (
    select studentid from enrollments where courseid in (
        select courseid from enrollments group by courseid having count(studentid) > 10
    )
);

-- 13. extract the year from the enrollmentdate of students
select studentid, firstname, enrollmentdate, year(enrollmentdate) as enrollment_year
from students;

-- 14. concatenate the instructor"s first and last name
select instructorid, concat(firstname, " ", lastname) as instructor_name
from instructors;

-- 15. running total of students enrolled in courses
select enrollmentid, studentid, courseid, enrollmentdate,
       count(*) over (order by enrollmentdate, enrollmentid) as running_total
from enrollments;

-- 16. label students as "senior" or "junior" based on year of enrollment (enrollment date more than 4 years before current date = "senior")
select studentid, firstname, lastname, enrollmentdate,
       case
           when enrollmentdate < date_sub(curdate(), interval 4 year) then "Senior"
           else "Junior"
       end as student_label
from students;