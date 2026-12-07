<div align="center">

<img src="https://capsule-render.vercel.app/api?type=venom&color=0:0F172A,50:7C3AED,100:F59E0B&height=260&section=header&text=FINAL%20PROJECT&fontSize=50&fontColor=FFFFFF&animation=fadeIn&fontAlignY=38&desc=MySQL%20Project%20%3A%20University%20Course%20Management%20System&descSize=18&descAlignY=60" width="100%" alt="Final Project header" />

<br>

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Workbench](https://img.shields.io/badge/MySQL-Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-16A34A?style=for-the-badge)

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=21&duration=3200&pause=900&color=F59E0B&center=true&vCenter=true&repeat=true&width=820&height=50&lines=select+%2A+from+university_system%3B;5+Tables+%C2%B7+16+Queries+%C2%B7+25+Records;CRUD+%C2%B7+JOIN+%C2%B7+SUBQUERY+%C2%B7+WINDOW+%C2%B7+CASE;Design+%C2%B7+Query+%C2%B7+Analyze+%C2%B7+Deliver" alt="Typing SQL" />

<br>

![Tables](https://img.shields.io/badge/Tables-5-7C3AED?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-16-F59E0B?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-25-16A34A?style=for-the-badge)

[🎯 Objective](#-objective) • [🗂️ Schema](#️-database-schema) • [🧠 Queries](#-queries) • [🔄 Workflow](#-workflow) • [📸 Preview](#-preview) • [🏆 Results](#-key-results) • [🚀 Run](#-getting-started) • [📁 Files](#-project-files)

</div>

---

## 🎯 Objective

**Final Project** is a complete SQL project that builds a functional **University Course Management System** in MySQL. It brings together everything learned in the course: **CRUD operations, Joins, Subqueries, Aggregations, Date and String functions, Window functions** and the **CASE expression**. 🎓

The system manages five core areas of a university:

| # | 🧩 Functionality | 📝 Handled by |
|:-:|:--|:--|
| 1️⃣ | **Student Information Management** | `Students` table |
| 2️⃣ | **Course Catalogue** | `Courses` table |
| 3️⃣ | **Instructor Details** | `Instructors` table |
| 4️⃣ | **Enrollment Tracking** | `Enrollments` table |
| 5️⃣ | **Academic Departments** | `Departments` table |

## 🗂️ Database Schema

Database name: **`final_pr`**

| 🗃️ Table | 🔑 Fields | 💡 Purpose | 📦 Rows |
|:--|:--|:--|:--:|
| 🎓 **Students** | StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate | Who the students are and when they joined | 5 |
| 📘 **Courses** | CourseID, CourseName, DepartmentID, Credits | Courses offered by the university | 5 |
| 👨‍🏫 **Instructors** | InstructorID, FirstName, LastName, Email, DepartmentID, Salary | Instructor details and salary | 5 |
| 📝 **Enrollments** | EnrollmentID, StudentID, CourseID, EnrollmentDate | Which student is enrolled in which course | 5 |
| 🏛️ **Departments** | DepartmentID, DepartmentName | Academic departments | 5 |

> 💡 The `Salary` column in `Instructors` is an extra field added for Query 8 (maximum instructor salary).

```mermaid
erDiagram
    Departments ||--o{ Courses : offers
    Departments ||--o{ Instructors : employs
    Students ||--o{ Enrollments : makes
    Courses ||--o{ Enrollments : receives

    Departments {
        int DepartmentID PK
        varchar DepartmentName
    }
    Students {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }
    Courses {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    Instructors {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        decimal Salary
    }
    Enrollments {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

> 🔗 `Courses` and `Instructors` link to `Departments` through `DepartmentID`. `Enrollments` links `Students` and `Courses` through `StudentID` and `CourseID`.

## ✨ Features

| 🔧 Concept | 💡 What it shows |
|:--|:--|
| ✏️ **CRUD** | `CREATE`, `INSERT`, `SELECT`, `UPDATE` and `DELETE` on all 5 tables |
| 🔎 **Filtering** | `WHERE`, `LIMIT`, `IN`, `OR` |
| 📊 **Aggregations** | `COUNT()`, `AVG()`, `MAX()` with `GROUP BY` and `HAVING` |
| 🔗 **Joins** | `INNER JOIN` and `LEFT JOIN` across multiple tables |
| 🧩 **Subqueries** | Nested `IN` subqueries |
| 📅 **Date functions** | `YEAR()`, `CURDATE()`, `DATE_SUB()` |
| 🔤 **String functions** | `CONCAT()` |
| 🪟 **Window functions** | Running total with `COUNT() OVER()` |
| 🏷️ **CASE expression** | Senior and Junior student labels |

**🧰 Tech stack:** `MySQL` · `SQL` · `MySQL Workbench`

## 🧠 Queries

All **16 queries** are listed in the same order as the project question. Click a group to expand the code. 👇

<details>
<summary>✏️ <b>CRUD Operations (Query 1)</b></summary>

<br>

**1️⃣ Perform CRUD operations on all tables.**

**➕ Create and Insert** (shown for the `Students` table, the other four tables follow the same pattern in the SQL file)
```sql
create database final_pr;
use final_pr;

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
```

**📖 Read**
```sql
select * from departments;
select * from students;
select * from courses;
select * from instructors;
select * from enrollments;
```

**✏️ Update** (the values are restored afterwards so the sample data stays as given)
```sql
update departments set departmentname = "applied physics" where departmentid = 3;
update students set email = "john.doe@gmail.com" where studentid = 1;
update courses set credits = 5 where courseid = 105;
update instructors set salary = 78000.00 where instructorid = 1;
update enrollments set enrollmentdate = "2022-08-05" where enrollmentid = 1;
```

**🗑️ Delete** (temporary rows are inserted first, then deleted)
```sql
delete from enrollments where enrollmentid = 6;
delete from instructors where instructorid = 6;
delete from courses where courseid = 106;
delete from students where studentid = 6;
delete from departments where departmentid = 6;
```

</details>

<details>
<summary>🔎 <b>Filtering (Queries 2 and 3)</b></summary>

<br>

**2️⃣ Retrieve students who enrolled after 2022.**
```sql
select * from students where year(enrollmentdate) > 2022;
```

**3️⃣ Retrieve courses offered by the Mathematics department with a limit of 5 courses.**
```sql
select c.courseid, c.coursename, c.credits
from courses c join departments d
on c.departmentid = d.departmentid
where d.departmentname = "Mathematics"
limit 5;
```

</details>

<details>
<summary>📊 <b>Grouping and Multiple Conditions (Queries 4 to 6)</b></summary>

<br>

**4️⃣ Number of students enrolled in each course, only courses with more than 5 students.**
```sql
select courseid, count(studentid) as total_students
from enrollments
group by courseid
having count(studentid) > 5;
```

**5️⃣ Students enrolled in both Introduction to SQL and Data Structures.**
```sql
select s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename in ("introduction to sql", "data structures")
group by s.studentid, s.firstname, s.lastname
having count(distinct c.coursename) = 2;
```

**6️⃣ Students enrolled in either Introduction to SQL or Data Structures.**
```sql
select distinct s.studentid, s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename = "introduction to sql"
   or c.coursename = "data structures";
```

</details>

<details>
<summary>🧮 <b>Aggregate Functions (Queries 7 to 9)</b></summary>

<br>

**7️⃣ Average number of credits for all courses.**
```sql
select avg(credits) as average_credits from courses;
```

**8️⃣ Maximum salary of instructors in the Computer Science department.**
```sql
select max(i.salary) as max_salary
from instructors i
join departments d on i.departmentid = d.departmentid
where d.departmentname = "computer science";
```

**9️⃣ Number of students enrolled in each department.**
```sql
select d.departmentname, count(distinct e.studentid) as total_students
from departments d
left join courses c on d.departmentid = c.departmentid
left join enrollments e on c.courseid = e.courseid
group by d.departmentid, d.departmentname;
```

</details>

<details>
<summary>🔗 <b>Joins and Subquery (Queries 10 to 12)</b></summary>

<br>

**🔟 INNER JOIN: students and their corresponding courses.**
```sql
select s.studentid, s.firstname, s.lastname, c.coursename
from students s
inner join enrollments e on s.studentid = e.studentid
inner join courses c on e.courseid = c.courseid;
```

**1️⃣1️⃣ LEFT JOIN: all students and their corresponding courses, if any.**
```sql
select s.studentid, s.firstname, s.lastname, c.coursename
from students s
left join enrollments e on s.studentid = e.studentid
left join courses c on e.courseid = c.courseid;
```

**1️⃣2️⃣ Subquery: students enrolled in courses that have more than 10 students.**
```sql
select *
from students
where studentid in (
    select studentid from enrollments where courseid in (
        select courseid from enrollments group by courseid having count(studentid) > 10
    )
);
```

</details>

<details>
<summary>🧰 <b>Date, String, Window and CASE (Queries 13 to 16)</b></summary>

<br>

**1️⃣3️⃣ Extract the year from the enrollment date of students.**
```sql
select studentid, firstname, enrollmentdate, year(enrollmentdate) as enrollment_year
from students;
```

**1️⃣4️⃣ Concatenate the instructor's first and last name.**
```sql
select instructorid, concat(firstname, " ", lastname) as instructor_name
from instructors;
```

**1️⃣5️⃣ Running total of students enrolled in courses.**
```sql
select enrollmentid, studentid, courseid, enrollmentdate,
       count(*) over (order by enrollmentdate, enrollmentid) as running_total
from enrollments;
```

**1️⃣6️⃣ Label students as Senior or Junior** (enrollment date more than 4 years before the current date is `Senior`, otherwise `Junior`).
```sql
select studentid, firstname, lastname, enrollmentdate,
       case
           when enrollmentdate < date_sub(curdate(), interval 4 year) then "Senior"
           else "Junior"
       end as student_label
from students;
```

</details>

## 🔄 Workflow

```mermaid
graph TD
    A["🚀 Create database final_pr"] --> B["🗃️ Create 5 tables"]
    B --> C["➕ Insert sample data"]
    C --> D["✏️ CRUD operations"]
    C --> E["🔎 Filtering and 📊 Aggregation"]
    C --> F["🔗 Joins and 🧩 Subquery"]
    C --> G["📅 Date, 🔤 String and 🪟 Window functions"]
    C --> H["🏷️ CASE expression"]
    D --> I["✅ Reports and insights"]
    E --> I
    F --> I
    G --> I
    H --> I
```

## 📸 Preview

<details align="center">
<summary>🧾 <b>Click to see 📸 Screenshots : </b></summary>

<div align="center">
<table>
<tr>
<td width="50%" align="center"><b>💻 SQL Code</b><br><br><img src="final_code_ss.png" alt="SQL code screenshot" width="100%"></td>
<td width="50%" align="center"><b>💻 SQL Output</b><br><br><img src="final_output_ss.png" alt="SQL Output screenshot" width="100%"></td>
</tr>
</table>
</div>

</details>
<br>

---

## 🏆 Key Results

Results after all queries run in order on the sample data.

| 📊 Query | ✅ Result |
|:--|:--|
| **1** · CRUD | All 5 tables are created with **5 rows each**. Updates are restored and the temporary rows are deleted |
| **2** · Enrolled after 2022 | **Rahul Mehta** and **Priya Shah** |
| **3** · Mathematics courses | **Data Structures**, **Calculus** and **Linear Algebra** |
| **4** · Courses with more than 5 students | No rows, because no course has more than 2 students |
| **5** · Both SQL and Data Structures | Only **Rahul Mehta** |
| **6** · Either SQL or Data Structures | **John Doe**, **Rahul Mehta**, **Jane Smith** |
| **7** · Average credits | **3.6** |
| **8** · Maximum Computer Science salary | **82,000.00** |
| **9** · Students per department | Computer Science **2**, Mathematics **3**, the other three departments **0** |
| **10** · INNER JOIN | **5 rows**, only students who are enrolled |
| **11** · LEFT JOIN | **6 rows**, **Amit Patel** appears with no course (`NULL`) |
| **12** · Courses with more than 10 students | No rows, because no course is that large |
| **13** · Enrollment year | `2022`, `2021`, `2023`, `2024`, `2020` |
| **14** · Instructor full name | `Alice Johnson`, `Bob Lee`, `Carol White`, `David Brown`, `Emma Davis` |
| **15** · Running total | Grows from **1** to **5** |
| **16** · Senior or Junior | **Senior**: John, Jane, Amit. **Junior**: Rahul, Priya |

- 📈 There are **5 enrollments** across **3 courses**, and **Data Structures** and **Introduction to SQL** have the most students.
- 🧩 Queries 4 and 12 return empty results on purpose. The logic is correct, the sample data is just small.
- 📅 Query 16 uses `CURDATE()`, so the labels can change as time passes.

> ⚠️ Sample data for learning only.

## 🚀 Getting Started

**Requires MySQL 8.0+ (window functions need 8.0) and MySQL Workbench (or the MySQL command line).**

**Option 1: MySQL Workbench**

1. 📂 Open **`Final_Project.sql`** in Workbench.
2. ▶️ Run the whole script (`Ctrl + Shift + Enter`).

**Option 2: Command line**

```bash
mysql -u root -p < Final_Project.sql
```

Run the script from the top, because the queries depend on the tables and data created before them. 🎉

## 📁 Project Files

```text
Final-Project/
├── Final_Project.sql      # Database, tables and all 16 queries
├── final_code_ss.png      # SQL code screenshot
├── final_output_ss.png    # SQL Output screenshot
└── README.md
```

## 🎓 Learning Outcomes

`CRUD` • `Joins` • `Subqueries` • `Aggregations` • `Date Functions` • `String Functions` • `Window Functions` • `CASE Expression` • `Database Design`

---

<div align="center">

### 👨‍💻 Author

**Hiren RW**

[![GitHub](https://img.shields.io/badge/GitHub-hiren--rw-181717?style=for-the-badge&logo=github)](https://github.com/hiren-rw)

**🎓 Query smart. Manage better.**

<img src="https://capsule-render.vercel.app/api?type=venom&color=0:0F172A,50:7C3AED,100:F59E0B&height=120&section=footer" width="100%" alt="Footer wave" />

</div>
