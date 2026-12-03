<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:7C3AED,100:F59E0B&height=240&section=header&text=DATA%20TRANSFORMER&fontSize=44&fontColor=FFFFFF&animation=twinkling&fontAlignY=36&desc=MySQL%20Project%20%3A%20Corporate%20Data%20Analysis%20System&descSize=17&descAlignY=58" width="100%" alt="Data Transformer header" />

<br>

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Workbench](https://img.shields.io/badge/MySQL-Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-16A34A?style=for-the-badge)

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&pause=1200&color=8B5CF6&center=true&vCenter=true&width=760&height=45&lines=SELECT+%2A+FROM+DataTransformer;3+Tables+%C2%B7+17+Queries;JOIN+%C2%B7+SUBQUERY+%C2%B7+WINDOW+%C2%B7+CASE;Extract+%C2%B7+Format+%C2%B7+Rank+%C2%B7+Categorize" alt="Typing SQL" />

<br>

![Tables](https://img.shields.io/badge/Tables-3-7C3AED?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-17-F59E0B?style=for-the-badge)
![Top Rank](https://img.shields.io/badge/Top%20Order-ID%20102-16A34A?style=for-the-badge)

[🎯 Objective](#-objective) • [🗂️ Schema](#️-database-schema) • [🧠 Queries](#-queries) • [🔄 Workflow](#-workflow) • [📸 Preview](#-preview) • [🏆 Results](#-key-results) • [🚀 Run](#-getting-started) • [📁 Files](#-project-files)

</div>

---

## 🎯 Objective

**Data Transformer** is a hands-on SQL project that simulates a **Corporate Data Analysis System** in MySQL. It builds three related tables and then **transforms and analyzes** their data with **Joins, Subqueries, Date and String functions, Window functions** and the **CASE expression**, the skills needed for reporting, analysis and complex queries. 🔄

The system covers three core areas:

| # | 🧩 Functionality | 📝 Handled by |
|:-:|:--|:--|
| 1️⃣ | **Customer Information Management** | `Customers` table |
| 2️⃣ | **Sales Transaction Processing** | `Orders` table |
| 3️⃣ | **Employee Performance Data** | `Employees` table |

## 🗂️ Database Schema

Database name: **`pr2_data_transformer`**

| 🗃️ Table | 🔑 Fields | 💡 Purpose | 📦 Sample Rows |
|:--|:--|:--|:--:|
| 👤 **Customers** | CustomerID, FirstName, LastName, Email, RegistrationDate | Who the customers are and when they registered | 2 |
| 🧾 **Orders** | OrderID, CustomerID, OrderDate, TotalAmount | Each sale made by a customer | 2 |
| 👔 **Employees** | EmployeeID, FirstName, LastName, Department, HireDate, Salary | Employee and salary data | 2 |

```mermaid
erDiagram
    Customers ||--o{ Orders : places

    Customers {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date RegistrationDate
    }
    Orders {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    Employees {
        int EmployeeID PK
        varchar FirstName
        varchar LastName
        varchar Department
        date HireDate
        decimal Salary
    }
```

> 🔗 `Orders.CustomerID` is a **foreign key** to `Customers.CustomerID`. The `Employees` table stands alone and is used for the salary queries.

## ✨ Features

| 🔧 Concept | 💡 What it shows |
|:--|:--|
| 🔗 **Joins** | `INNER`, `LEFT`, `RIGHT` and `FULL OUTER` (emulated with `UNION`) |
| 🧩 **Subqueries** | Customers above the average order, employees above the average salary |
| 📅 **Date functions** | `YEAR()`, `MONTH()`, `DATEDIFF()`, `CURDATE()`, `DATE_FORMAT()` |
| 🔤 **String functions** | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| 🪟 **Window functions** | Running total with `SUM() OVER()`, ranking with `RANK() OVER()` |
| 🏷️ **CASE expression** | Order discounts and salary categories |

**🧰 Tech stack:** `MySQL` · `SQL` · `MySQL Workbench`

## 🧠 Queries

All **17 queries** are grouped by concept. Click a group to expand the code. 👇

<details>
<summary>🔗 <b>Joins (Queries 1 to 4)</b></summary>

<br>

**1️⃣ INNER JOIN:** retrieve all orders and customer details where orders exist.
```sql
select o.*, c.customerid, c.firstname, c.lastname, c.email
from orders o inner join customers c
on o.customerid = c.customerid;
```

**2️⃣ LEFT JOIN:** retrieve all customers and their corresponding orders (if any).
```sql
select c.*, o.orderid, o.orderdate, o.totalamount
from customers c left join orders o
on c.customerid = o.customerid;
```

**3️⃣ RIGHT JOIN:** retrieve all orders and their corresponding customers (if any).
```sql
select o.*, c.firstname, c.lastname, c.email, c.registrationdate
from customers c right join orders o
on c.customerid = o.customerid;
```

**4️⃣ FULL OUTER JOIN:** retrieve all customers and all orders, regardless of matching.
```sql
select c.customerid, c.firstname, c.lastname, o.orderid, o.orderdate, o.totalamount
from customers c left join orders o
on c.customerid = o.customerid
union
select c.customerid, c.firstname, c.lastname, o.orderid, o.orderdate, o.totalamount
from customers c right join orders o
on c.customerid = o.customerid;
```
> 💡 MySQL has no `FULL OUTER JOIN` keyword, so it is built by combining a `LEFT JOIN` and a `RIGHT JOIN` with `UNION`.

</details>

<details>
<summary>🧩 <b>Subqueries (Queries 5 and 6)</b></summary>

<br>

**5️⃣ Customers who placed orders worth more than the average amount.**
```sql
select * from customers
where customerid in (
    select customerid from orders
    where totalamount > (
        select avg(totalamount) from orders
    )
);
```

**6️⃣ Employees with salaries above the average salary.**
```sql
select * from employees
where salary > (select avg(salary) from employees);
```

</details>

<details>
<summary>📅 <b>Date Functions (Queries 7 to 9)</b></summary>

<br>

**7️⃣ Extract the year and month from the order date.**
```sql
select orderid, orderdate,
    year(orderdate) as OrderYear,
    month(orderdate) as OrderMonth
from orders;
```

**8️⃣ Difference in days between the order date and the current date.**
```sql
select orderid, orderdate,
    datediff(curdate(), orderdate) as Diff_in_days
from orders;
```

**9️⃣ Format the order date as `DD-MMM-YYYY`.**
```sql
select orderid,
    date_format(orderdate, "%d-%b-%Y") as formatted_date
from orders;
```

</details>

<details>
<summary>🔤 <b>String Functions (Queries 10 to 13)</b></summary>

<br>

**🔟 Concatenate first name and last name into a full name.**
```sql
select customerid,
    concat(firstname, " ", lastname) as fullname
from customers;
```

**1️⃣1️⃣ Replace part of a string (`John` becomes `Jonathan`).**
```sql
select customerid,
    replace(firstname, "John", "Jonathan") as updated
from customers;
```

**1️⃣2️⃣ Convert first name to uppercase and last name to lowercase.**
```sql
select upper(firstname), lower(lastname) from customers;
```

**1️⃣3️⃣ Trim extra spaces from the email field.**
```sql
select customerid, trim(email) as trimmed from customers;
```

</details>

<details>
<summary>🪟 <b>Window Functions (Queries 14 and 15)</b></summary>

<br>

**1️⃣4️⃣ Running total of the order amount.**
```sql
select orderid, orderdate, totalamount,
    sum(totalamount) over(order by orderdate, orderid) as runningtotal
from orders;
```

**1️⃣5️⃣ Rank orders by amount using `RANK()`.**
```sql
select orderid, totalamount,
    rank() over(order by totalamount desc) as orderrank
from orders;
```

</details>

<details>
<summary>🏷️ <b>CASE Expression (Queries 16 and 17)</b></summary>

<br>

**1️⃣6️⃣ Assign a discount based on the order amount** (above 1000: 10% off, above 500: 5% off).
```sql
select
    orderid, totalamount,
    case
        when totalamount > 1000 then "10% off"
        when totalamount > 500 then "5% off"
        else "no discount"
    end as discount
from orders;
```

**1️⃣7️⃣ Categorize employee salaries as high, medium or low.**
```sql
select
    employeeid, firstname, lastname, salary,
    case
        when salary >= 55000 then "high"
        when salary >= 50000 then "medium"
        else "low"
    end as salarycategory
from employees;
```

</details>

## 🔄 Workflow

```mermaid
graph TD
    A["🚀 Create database pr2_data_transformer"] --> B["🗃️ Create 3 tables"]
    B --> C["➕ Insert sample data"]
    C --> D["🔗 Joins"]
    C --> E["🧩 Subqueries"]
    C --> F["📅 Date and 🔤 String functions"]
    C --> G["🪟 Window functions"]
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
<td width="50%" align="center"><b>💻 SQL Code</b><br><br><img src="2_code_ss.png" alt="SQL code screenshot" width="100%"></td>
<td width="50%" align="center"><b>💻 SQL Output</b><br><br><img src="2_output_ss.png" alt="SQL Output screenshot" width="100%"></td>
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
| **1 to 4** · Joins | Both orders match their customers, so all four joins return 2 rows |
| **5** · Orders above average | Only **Jane Smith** (average order is 175.625, her order is 200.75) |
| **6** · Salary above average | Only **Susan Lee** (average salary is 52,500.00, hers is 55,000.00) |
| **7** · Year and month | Order 101 and 102 → **2023**, month **7** |
| **8** · Days since order | Changes every day because it uses `CURDATE()` (the screenshot shows 1251 and 1249) |
| **9** · Date format | `01-Jul-2023` and `03-Jul-2023` |
| **10** · Full name | `John Doe`, `Jane Smith` |
| **11** · Replace | `John` → `Jonathan`, `Jane` stays the same |
| **12** · Upper / lower | `JOHN doe`, `JANE smith` |
| **14** · Running total | 150.50 → **351.25** |
| **15** · Rank | Order **102** is rank 1, order **101** is rank 2 |
| **16** · Discount | Both orders get **no discount** (both are under 500) |
| **17** · Salary category | Mark Johnson is **medium**, Susan Lee is **high** |

- 💰 Total order value is **351.25**, with a highest order of **200.75** and a lowest of **150.50**.
- 🧩 The `FULL OUTER JOIN` is built with `UNION`, which also removes duplicate rows.

> ⚠️ Sample data for learning only.

## 🚀 Getting Started

**Requires MySQL 8.0+ (window functions need 8.0) and MySQL Workbench (or the MySQL command line).**

**Option 1: MySQL Workbench**

1. 📂 Open **`data_transformer.sql`** in Workbench.
2. ▶️ Run the whole script (`Ctrl + Shift + Enter`).

**Option 2: Command line**

```bash
mysql -u root -p < data_transformer.sql
```

Run the script from the top, because the queries depend on the tables and data created before them. 🎉

## 📁 Project Files

```text
Data-Transformer/
├── data_transformer.sql   # Database, tables and all 17 queries
├── 2_code_ss.png          # SQL code screenshot
├── 2_output_ss.png        # SQL Output screenshot
└── README.md
```

## 🎓 Learning Outcomes

`Joins` • `Subqueries` • `Date Functions` • `String Functions` • `Window Functions` • `CASE Expression` • `Data Transformation`

---

<div align="center">

### 👨‍💻 Author

**Hiren RW**

[![GitHub](https://img.shields.io/badge/GitHub-hiren--rw-181717?style=for-the-badge&logo=github)](https://github.com/hiren-rw)

**🔄 Transform the data.**

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:7C3AED,100:F59E0B&height=120&section=footer" width="100%" alt="Footer wave" />

</div>
