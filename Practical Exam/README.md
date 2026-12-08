<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0B132B,50:1C7C7D,100:2EC4B6&height=280&section=header&text=SMART%20LIBRARY&fontSize=62&fontColor=FFFFFF&animation=twinkling&fontAlignY=36&desc=Practical%20Exam%20%3A%20Smart%20Library%20Management%20System&descSize=20&descAlignY=58" width="100%" alt="Smart Library header" />

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Workbench](https://img.shields.io/badge/MySQL-Workbench-0B132B?style=for-the-badge&logo=mysql&logoColor=2EC4B6)
![Status](https://img.shields.io/badge/Status-Complete-2EC4B6?style=for-the-badge)

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&duration=2800&pause=800&color=2EC4B6&center=true&vCenter=true&repeat=true&width=860&height=55&lines=select+%2A+from+Books+where+available_copies+%3E+0%3B;4+Tables+%C2%B7+12+Tasks+%C2%B7+45+Queries+%C2%B7+44+Records;CRUD+%C2%B7+JOIN+%C2%B7+SUBQUERY+%C2%B7+WINDOW+%C2%B7+CASE;Borrow+%C2%B7+Return+%C2%B7+Track+%C2%B7+Analyze" alt="Typing SQL" />

![Tables](https://img.shields.io/badge/Tables-4-1C7C7D?style=for-the-badge)
![Tasks](https://img.shields.io/badge/Tasks-12-2EC4B6?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-45-0B132B?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-44-FF6B6B?style=for-the-badge)

[🎯 Objective](#-objective) • [🧬 Schema](#-database-schema) • [✨ Features](#-features) • [🧠 Queries](#-queries) • [🔄 Workflow](#-workflow) • [📸 Preview](#-preview) • [🏆 Results](#-key-results) • [🚀 Run](#-getting-started) • [📁 Files](#-project-files)

</div>

---

## 🎯 Objective

**Practical Exam: Smart Library Management System** is a complete SQL project that builds a working library database in **MySQL**. It lets a librarian manage books, authors, members and borrowing records, and then analyze that data with **CRUD operations, filtering, sorting, aggregation, keys, joins, subqueries, date and string functions, window functions** and **CASE expressions**. 📚

The system supports four core librarian tasks:

| # | 🧩 Functionality | 📝 Handled by |
|:-:|:--|:--|
| 1️⃣ | **Manage Books and Authors** (store, update, delete, search) | `Books` and `Authors` tables |
| 2️⃣ | **Manage Members** (registration, borrowing, returning) | `Members` table |
| 3️⃣ | **Track Transactions** (borrow and return dates, fines for late returns) | `Transactions` table |
| 4️⃣ | **Analyze Book and Member Data** (most borrowed books, active members) | Queries in sections 2 to 12 |

## 🧬 Database Schema

Database name: **`library_management`**

| 🗃️ Table | 🔑 Fields | 💡 Purpose | 📦 Rows |
|:--|:--|:--|:--:|
| ✍️ **Authors** | author_id, name, email | Who wrote the books | 6 |
| 🧑‍🤝‍🧑 **Members** | member_id, name, email, phone_number, membership_date | Library members and when they joined | 8 |
| 📖 **Books** | book_id, title, author_id, category, isbn, published_date, price, available_copies | The book catalogue and stock | 12 |
| 🔁 **Transactions** | transaction_id, member_id, book_id, borrow_date, return_date, fine_amount | Every borrow and return, with fines | 18 |

> 💡 The row counts are the records inserted by the script. The delete query in section 1 later removes 2 inactive members, so `Members` ends with 6 rows.

```mermaid
erDiagram
    Authors ||--o{ Books : writes
    Members ||--o{ Transactions : borrows
    Books ||--o{ Transactions : "is borrowed in"

    Authors {
        int author_id PK
        varchar name
        varchar email
    }
    Members {
        int member_id PK
        varchar name
        varchar email
        varchar phone_number
        date membership_date
    }
    Books {
        int book_id PK
        varchar title
        int author_id FK
        varchar category
        varchar isbn
        date published_date
        decimal price
        int available_copies
    }
    Transactions {
        int transaction_id PK
        int member_id FK
        int book_id FK
        date borrow_date
        date return_date
        decimal fine_amount
    }
```

> 🔗 `Books` links to `Authors` through `author_id`. `Transactions` links `Members` and `Books` through `member_id` and `book_id`. All keys are created inside the `create table` statements.

## ✨ Features

| 🔧 Concept | 💡 What it shows |
|:--|:--|
| ✏️ **CRUD** | `INSERT`, `UPDATE`, `DELETE` and `SELECT` on the library data |
| 🔎 **Clauses** | `WHERE`, `HAVING`, `LIMIT` |
| ⚙️ **Operators** | `AND`, `OR`, `NOT` |
| 📊 **Sorting and grouping** | `ORDER BY`, `GROUP BY` |
| 🧮 **Aggregates** | `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()` |
| 🔑 **Keys** | Primary keys and foreign keys linking all four tables |
| 🔗 **Joins** | `INNER`, `LEFT`, `RIGHT` and `FULL OUTER` (built with `UNION`) |
| 🧩 **Subqueries** | Nested `IN`, scalar and `NOT IN` subqueries |
| 📅 **Date functions** | `YEAR()`, `DATEDIFF()`, `DATE_FORMAT()`, `CURDATE()`, `DATE_SUB()` |
| 🔤 **String functions** | `UPPER()`, `TRIM()`, `IFNULL()` |
| 🪟 **Window functions** | `RANK()`, running count, 3-month moving average |
| 🏷️ **CASE expression** | Membership status and book categories |

**🧰 Tech stack:** `MySQL` · `SQL` · `MySQL Workbench`

## 🧠 Queries

All **12 tasks** are listed in the same order as the project question. Click a group to expand the code. 👇

<details>
<summary>🏗️ <b>Database Setup and Tables</b></summary>

<br>

```sql
create database library_management;
use library_management;

create table Authors (
    author_id int primary key auto_increment,
    name varchar(50) ,
    email varchar(50)
);

create table Members (
    member_id int primary key auto_increment,
    name varchar(50) ,
    email varchar(50),
    phone_number varchar(10),
    membership_date date
);

create table Books (
    book_id int primary key auto_increment,
    title varchar(50) ,
    author_id int ,
    category varchar(50),
    isbn varchar(20),
    published_date date,
    price decimal(10,2),
    available_copies int,
    foreign key (author_id) references Authors(author_id)
);

create table Transactions (
    transaction_id int primary key auto_increment,
    member_id int ,
    book_id int ,
    borrow_date date ,
    return_date date,
    fine_amount decimal(10,2),
    foreign key (member_id) references Members(member_id),
    foreign key (book_id) references Books(book_id)
);
```

</details>

<details>
<summary>✏️ <b>1. CRUD Operations</b></summary>

<br>

**➕ Insert new authors, members and books** (shown for `Authors`, the other tables follow the same pattern in the SQL file)
```sql
insert into Authors (name, email) values
    (" Rahul Verma ", "rahul.verma@example.com"),
    ("Anita Rao", "anita.rao@example.com"),
    ("Meera Kapoor ", "meera.kapoor@example.com"),
    ("Sanjay Gupta", null),
    ("Elena Fischer", "elena.fischer@example.com"),
    ("David Clarke", "david.clarke@example.com");
```

**🔁 Insert borrow records** (fine = 5 per day after 14 days)
```sql
insert into Transactions (member_id, book_id, borrow_date, return_date, fine_amount) values
    (1, 1, "2026-01-10", "2026-01-20", 0),
    (1, 2, "2026-02-05", "2026-02-25", 30),
    (1, 4, "2026-07-12", "2026-07-24", 0),
    -- ... 18 records in total, see library_management.sql
    (6, 2, "2026-11-20", "2026-12-04", 0);
```

**✏️ Update book availability after a book is borrowed or returned**
```sql
update Books set available_copies = available_copies - 1 where book_id = 12;
update Books set available_copies = available_copies + 1 where book_id = 12;
```

**🗑️ Delete members who have not borrowed any books in the last year**
```sql
delete from Members
where member_id not in (
    select member_id from Transactions
    where borrow_date >= date_sub(curdate(), interval 1 year)
);
```

**📖 Retrieve all books with available copies**
```sql
select * from Books where available_copies > 0;
```

</details>

<details>
<summary>🔎 <b>2. SQL Clauses (WHERE, HAVING, LIMIT)</b></summary>

<br>

**Books published after the year 2015**
```sql
select * from Books where year(published_date) > 2015;
```

**Top 5 most expensive books**
```sql
select * from Books order by price desc limit 5;
```

**Members who joined before 2022**
```sql
select * from Members where year(membership_date) < 2022;
```

**Extra query: categories having more than 2 books**
```sql
select category, count(*) as total_books
from Books
group by category
having count(*) > 2;
```

</details>

<details>
<summary>⚙️ <b>3. SQL Operators (AND, OR, NOT)</b></summary>

<br>

**Science books priced below 500**
```sql
select * from Books where category = "Science" and price < 500;
```

**Books that are not available for borrowing**
```sql
select * from Books where not available_copies > 0;
```

**Members who joined after 2020 or have borrowed more than 3 books**
```sql
select * from Members
where year(membership_date) > 2020 or member_id in (
        select member_id from Transactions
        group by member_id
        having count(*) > 3
   );
```

</details>

<details>
<summary>📊 <b>4. Sorting and Grouping (ORDER BY, GROUP BY)</b></summary>

<br>

**All books sorted by title**
```sql
select * from Books order by title;
```

**Number of books borrowed by each member**
```sql
select m.member_id, m.name, count(t.transaction_id) as books_borrowed
from Members m
left join Transactions t on m.member_id = t.member_id
group by m.member_id, m.name;
```

**Books grouped by category with total count**
```sql
select category, count(*) as total_books from Books group by category;
```

</details>

<details>
<summary>🧮 <b>5. Aggregate Functions (SUM, AVG, MAX, MIN, COUNT)</b></summary>

<br>

**Total number of books in each category**
```sql
select category, count(*) as total_books
from Books
group by category;
```

**Average price of books in the library (with min and max)**
```sql
select avg(price) as average_price,
       min(price) as lowest_price,
       max(price) as highest_price
from Books;
```

**Most borrowed book**
```sql
select b.book_id, b.title, count(t.transaction_id) as times_borrowed
from Books b
inner join Transactions t on b.book_id = t.book_id
group by b.book_id, b.title
order by times_borrowed desc
limit 1;
```

**Total fines collected**
```sql
select sum(fine_amount) as total_fines from Transactions;
```

</details>

<details>
<summary>🔑 <b>6. Primary and Foreign Key Relationships</b></summary>

<br>

All relationships are created inside the `create table` statements, so no separate query is needed.

| 🔗 Relationship | 🔑 Key |
|:--|:--|
| Books are linked to authors | `Books.author_id` references `Authors.author_id` |
| Members are linked to their transactions | `Transactions.member_id` references `Members.member_id` |
| Books are linked to their transactions | `Transactions.book_id` references `Books.book_id` |

```sql
foreign key (author_id) references Authors(author_id)
foreign key (member_id) references Members(member_id)
foreign key (book_id) references Books(book_id)
```

</details>

<details>
<summary>🔗 <b>7. Joins</b></summary>

<br>

**Books with their author names (INNER JOIN)**
```sql
select b.book_id, b.title, a.name as author_name
from Books b inner join Authors a
on b.author_id = a.author_id;
```

**Members who have borrowed books (LEFT JOIN)**
```sql
select m.member_id, m.name, b.title, t.borrow_date, t.return_date
from Members m
left join Transactions t on m.member_id = t.member_id
left join Books b on t.book_id = b.book_id
where t.transaction_id is not null;
```

**Books that have not been borrowed (RIGHT JOIN)**
```sql
select b.book_id, b.title
from Transactions t
right join Books b on t.book_id = b.book_id
where t.transaction_id is null;
```

**Members who have never borrowed a book (FULL OUTER JOIN)**

> MySQL has no `FULL OUTER JOIN`, so it is built with `LEFT JOIN` + `UNION` + `RIGHT JOIN`.
```sql
select m.member_id, m.name
from Members m
left join Transactions t on m.member_id = t.member_id
where t.transaction_id is null
union
select m.member_id, m.name
from Members m
right join Transactions t on m.member_id = t.member_id
where m.member_id is null;
```

</details>

<details>
<summary>🧩 <b>8. Subqueries</b></summary>

<br>

**Books borrowed by members who registered after 2022**
```sql
select title
from Books
where book_id in (
    select book_id from Transactions where member_id in (
        select member_id from Members where year(membership_date) > 2022
    )
);
```

**Most borrowed book**
```sql
select title as most_borrowed_book
from Books
where book_id = (
    select book_id from Transactions group by book_id
    order by count(*) desc limit 1
);
```

**Members who have never borrowed a book**
```sql
select * from Members where member_id not in (select member_id from Transactions);
```

</details>

<details>
<summary>📅 <b>9. Date and Time Functions</b></summary>

<br>

**Count of books by publication year**
```sql
select year(published_date) as publication_year, count(*) as total_books
from Books
group by year(published_date)
order by publication_year;
```

**Days between borrow_date and return_date, and late return fine** (14 days allowed, fine of 5 per extra day)
```sql
select transaction_id,
       borrow_date,
       return_date,
       datediff(return_date, borrow_date) as days_borrowed,
       greatest(datediff(return_date, borrow_date) - 14, 0) * 5 as late_fine
from Transactions
where return_date is not null;
```

**borrow_date formatted as DD-MM-YYYY**
```sql
select transaction_id, date_format(borrow_date, "%d-%m-%Y") as borrow_date
from Transactions;
```

</details>

<details>
<summary>🔤 <b>10. String Manipulation Functions</b></summary>

<br>

**Book titles in uppercase**
```sql
select book_id, upper(title) as title from Books;
```

**Author names with whitespace trimmed**
```sql
select author_id, trim(name) as name from Authors;
```

**Missing email values replaced with "Not Provided"**
```sql
select member_id, name, ifnull(email, "Not Provided") as email from Members;
select author_id, trim(name) as name, ifnull(email, "Not Provided") as email from Authors;
```

</details>

<details>
<summary>🪟 <b>11. Window Functions</b></summary>

<br>

**Rank books by number of times borrowed**
```sql
select b.book_id,
       b.title,
       count(t.transaction_id) as times_borrowed,
       rank() over (order by count(t.transaction_id) desc) as borrow_rank
from Books b
left join Transactions t on b.book_id = t.book_id
group by b.book_id, b.title;
```

**Cumulative number of books borrowed per member**
```sql
select member_id,
       transaction_id,
       borrow_date,
       count(*) over (
           partition by member_id
           order by borrow_date, transaction_id
       ) as cumulative_books
from Transactions;
```

**Moving average of books borrowed over the last 3 months**
```sql
with monthly_borrows as (
    select date_format(borrow_date, "%Y-%m") as borrow_month,
           count(*) as books_borrowed
    from Transactions
    group by date_format(borrow_date, "%Y-%m")
)
select borrow_month,
       books_borrowed,
       avg(books_borrowed) over (
           order by borrow_month
           rows between 2 preceding and current row
       ) as moving_avg_3_months
from monthly_borrows;
```

</details>

<details>
<summary>🏷️ <b>12. SQL CASE Expressions</b></summary>

<br>

**Membership_Status: Active if the member borrowed a book in the last 6 months, otherwise Inactive**
```sql
select m.member_id,
       m.name,
       case
           when max(t.borrow_date) >= date_sub(curdate(), interval 6 month) then "Active"
           else "Inactive"
       end as membership_status
from Members m
left join Transactions t on m.member_id = t.member_id
group by m.member_id, m.name;
```

**Categorize books: New Arrival (after 2020), Classic (before 2000), Regular (others)**
```sql
select book_id,
       title,
       published_date,
       case
           when year(published_date) > 2020 then "New Arrival"
           when year(published_date) < 2000 then "Classic"
           else "Regular"
       end as book_type
from Books;
```

</details>

## 🔄 Workflow

```mermaid
graph TD
    A["🚀 Create database library_management"] --> B["🗃️ Create 4 tables with keys"]
    B --> C["➕ Insert authors, members, books, transactions"]
    C --> D["✏️ CRUD operations"]
    C --> E["🔎 Clauses, operators, sorting and aggregates"]
    C --> F["🔗 Joins and 🧩 Subqueries"]
    C --> G["📅 Date, 🔤 String and 🪟 Window functions"]
    C --> H["🏷️ CASE expressions"]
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
<td width="50%" align="center"><b>💻 SQL Code</b><br><br><img src="exam_code_ss.png" alt="SQL code screenshot" width="100%"></td>
<td width="50%" align="center"><b>💻 SQL Output</b><br><br><img src="exam_output_ss.png" alt="SQL Output screenshot" width="100%"></td>
</tr>
</table>
</div>

</details>
<br>

---

## 🏆 Key Results

Results after all queries run in order on the sample data.

| 📊 Task | ✅ Result |
|:--|:--|
| **1** · CRUD | **44 records** inserted (6 authors, 8 members, 12 books, 18 transactions). The delete removes **Isha Trivedi** and **Manav Rana**, so **6 members** remain. **10 books** have available copies |
| **2** · Clauses | **6 books** published after 2015. Top 5 priciest: **Data Analysis Handbook** (700), **Cosmic Journeys** (650), **Learning Python Basics** (550), **Modern India** (520), **The Quantum World** (480). Joined before 2022: **Aarav Shah**, **Priya Patel**, **Vikram Singh**. Categories with more than 2 books: **Science** and **Fiction** (4 each) |
| **3** · Operators | Science books under 500: **Physics Made Simple**, **The Quantum World**, **Chemistry Around Us**. Not available: **Cosmic Journeys** and **Data Analysis Handbook**. Joined after 2020 or borrowed more than 3 books: **5 members** (Vikram Singh is excluded) |
| **4** · Sorting and grouping | Books borrowed: **Aarav 5**, Rohan 3, Kavya 3, Vikram 3, Priya 2, Neha 2. Books per category: Science 4, Fiction 4, History 2, Technology 2 |
| **5** · Aggregates | Average price **424.42** (lowest 199, highest 700). Most borrowed book: **Physics Made Simple** (4 times). Total fines: **210.00** |
| **6** · Keys | `Books` → `Authors`, `Transactions` → `Members`, `Transactions` → `Books` |
| **7** · Joins | INNER JOIN: **12 books** with authors. LEFT JOIN: **18 borrow records**. RIGHT JOIN: **4 books** never borrowed (Cosmic Journeys, Data Analysis Handbook, Garden of Words, Chemistry Around Us). FULL OUTER JOIN: no rows |
| **8** · Subqueries | Books borrowed by members registered after 2022: **Physics Made Simple**, **Modern India**, **Silent Streets**, **Learning Python Basics**. Most borrowed: **Physics Made Simple**. Never borrowed: no rows |
| **9** · Date and time | **One book** for each of 12 publication years (1990 to 2023). **5 late returns** with fines of 30, 70, 10, 40 and 60. Dates shown as `10-01-2026` |
| **10** · String functions | Titles in **UPPERCASE**. `" Rahul Verma "` becomes `"Rahul Verma"`. Missing emails (**Kavya Desai**, **Sanjay Gupta**) show **Not Provided** |
| **11** · Window functions | **Physics Made Simple** ranks 1st (4), **The Quantum World** 2nd (3). Aarav's running count reaches **5**. The 3-month moving average peaks at **2.33** in November 2026 |
| **12** · CASE | Active: **Aarav, Rohan, Kavya, Neha**. Inactive: **Priya, Vikram**. New Arrival: 3 books, Classic: 3 books, Regular: 6 books |

- 📈 **Physics Made Simple** is the most borrowed book, and **Aarav Shah** is the most active member with 5 borrows.
- 🧩 The FULL OUTER JOIN and the "never borrowed" subquery return **no rows on purpose**. The delete query in task 1 runs first and removes the two members who never borrowed a book.
- 📅 Tasks 1 and 12 use `CURDATE()`, so the deleted members and the Active or Inactive labels can change as time passes.

> ⚠️ Sample data for learning only.

## 🚀 Getting Started

**Requires MySQL 8.0+ (window functions and `WITH` need 8.0) and MySQL Workbench (or the MySQL command line).**

**Option 1: MySQL Workbench**

1. 📂 Open **`library_management.sql`** in Workbench.
2. ▶️ Run the whole script (`Ctrl + Shift + Enter`).

**Option 2: Command line**

```bash
mysql -u root -p < library_management.sql
```

Run the script from the top, because the queries depend on the tables and data created before them. To run it again, first drop the old database:

```sql
drop database library_management;
```

🎉

## 📁 Project Files

```text
Smart-Library-Management-System/
├── library_management.sql   # Database, tables and all queries
├── exam_code_ss.png         # SQL code screenshot
├── exam_output_ss.png       # SQL output screenshot
└── README.md
```

## 🎓 Learning Outcomes

`CRUD` • `Clauses` • `Operators` • `Aggregations` • `Keys` • `Joins` • `Subqueries` • `Date Functions` • `String Functions` • `Window Functions` • `CASE Expressions` • `Database Design`

---

<div align="center">

### 👨‍💻 Author

**Hiren RW**

[![GitHub](https://img.shields.io/badge/GitHub-hiren--rw-0B132B?style=for-the-badge&logo=github&logoColor=2EC4B6)](https://github.com/hiren-rw)

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=18&duration=3000&pause=1000&color=2EC4B6&center=true&vCenter=true&repeat=true&width=520&height=40&lines=Query+smart.+Manage+better.;Thanks+for+visiting+%E2%9C%A8" alt="Closing line" />

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0B132B,50:1C7C7D,100:2EC4B6&height=140&section=footer" width="100%" alt="Footer wave" />

</div>