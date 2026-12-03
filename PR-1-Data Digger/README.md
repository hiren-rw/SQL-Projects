<div align="center">

<img src="https://capsule-render.vercel.app/api?type=blur&color=0:0F172A,50:0EA5E9,100:22D3EE&height=230&section=header&text=DATA%20DIGGER&fontSize=44&fontColor=FFFFFF&animation=fadeIn&fontAlignY=45&desc=MySQL%20Project%20%3A%20E-Commerce%20Store%20Database&descSize=17&descAlignY=65" width="100%" alt="Data Digger header" />

<br>

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Workbench](https://img.shields.io/badge/MySQL-Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-16A34A?style=for-the-badge)

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&pause=1200&color=0EA5E9&center=true&vCenter=true&width=720&height=45&lines=SELECT+%2A+FROM+DataDigger;4+Tables+%C2%B7+22+Queries;CREATE+%C2%B7+INSERT+%C2%B7+UPDATE+%C2%B7+DELETE;Design+%C2%B7+Insert+%C2%B7+Query+%C2%B7+Analyze" alt="Typing SQL" />

<br>

![Revenue](https://img.shields.io/badge/Total%20Revenue-%E2%82%B99%2C700-0EA5E9?style=for-the-badge)
![Orders](https://img.shields.io/badge/Avg%20Order-%E2%82%B91%2C575-22D3EE?style=for-the-badge)
![Top Product](https://img.shields.io/badge/Top%20Product-ID%20201-16A34A?style=for-the-badge)

[🎯 Objective](#-objective) • [🗂️ Schema](#️-database-schema) • [✨ Features](#-features) • [🔄 Workflow](#-workflow) • [📸 Preview](#-preview) • [🏆 Results](#-key-results) • [🚀 Run](#-getting-started) • [📁 Files](#-project-files)

</div>

---

## 🎯 Objective

**Data Digger** is a hands-on SQL project that builds and queries the database of an **E-Commerce Store** in MySQL. It practices **CRUD operations**, clauses, operators and **aggregate functions** on four related tables. 🛒

## 🗂️ Database Schema

Database name: **`DataDigger`**

| 🗃️ Table | 🔑 Fields | 💡 Purpose | ❓ Queries |
|:--|:--|:--|:--:|
| 👤 **Customers** | CustomerID, Name, Email, Address | Who buys from the store | 5 |
| 🧾 **Orders** | OrderID, CustomerID, OrderDate, TotalAmount | Each order placed by a customer | 6 |
| 📦 **Products** | ProductID, ProductName, Price, Stock | Items for sale and their stock | 6 |
| 🔗 **OrderDetails** | OrderDetailID, OrderID, ProductID, Quantity, SubTotal | Which products are in which order | 5 |

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Orders ||--|{ OrderDetails : contains
    Products ||--o{ OrderDetails : "appears in"

    Customers {
        int CustomerID
        varchar Name
        varchar Email
        varchar Address
    }
    Orders {
        int OrderID
        int CustomerID
        date OrderDate
        decimal TotalAmount
    }
    Products {
        int ProductID
        varchar ProductName
        decimal Price
        int Stock
    }
    OrderDetails {
        int OrderDetailID
        int OrderID
        int ProductID
        int Quantity
        decimal SubTotal
    }
```

## ✨ Features

| 🔧 Concept | 💡 What it shows |
|:--|:--|
| ➕ **INSERT** | 5 sample rows added to every table |
| 📖 **SELECT** | Fetch all rows, or a specific customer, order or product |
| ✏️ **UPDATE** | Change a customer's address, an order total and a product price |
| 🗑️ **DELETE** | Remove a customer, an order and an out-of-stock product |
| 🔍 **WHERE** | Filter by name, customer, order, product and date |
| ↕️ **ORDER BY** | Products sorted by price, high to low |
| 📏 **Range filter** | Products priced between ₹500 and ₹2000 |
| 📅 **Date filter** | Orders placed in the last 30 days |
| 🧮 **Aggregates** | `MAX()`, `MIN()`, `AVG()`, `SUM()`, `COUNT()` |
| 🏅 **GROUP BY + LIMIT** | Top 3 most ordered products |

**🧰 Tech stack:** `MySQL` · `SQL` · `MySQL Workbench`

## 🔄 Workflow

```mermaid
graph TD
    A["🚀 Create database DataDigger"] --> B["🗃️ Create 4 tables"]
    B --> C["➕ Insert sample data"]
    C --> D["📖 Retrieve data"]
    C --> E["✏️ Update records"]
    C --> F["🗑️ Delete records"]
    C --> G["🧮 Aggregate and group"]
    D --> H["✅ Insights"]
    E --> H
    F --> H
    G --> H
```

## 📸 Preview

<details align="center">
<summary>🧾 <b>Click to see 📸 Screenshots : </b></summary>

<div align="center">
<table>
<tr>
<td width="50%" align="center"><b>💻 SQL Code</b><br><br><img src="1_code_ss.png" alt="SQL code screenshot" width="100%"></td>
<td width="50%" align="center"><b>💻 SQL Output</b><br><br><img src="1_output_ss.png" alt="SQL Output screenshot" width="100%"></td>
</tr>
</table>
</div>

</details>
<br>

---

## 🏆 Key Results

Results after all queries run in order on the sample data.

| 📊 Metric | 💰 Result |
|:--|:--:|
| **Total revenue** (`SUM` of SubTotal) | ₹9,700 |
| **Highest order** | ₹2,500 |
| **Lowest order** | ₹800 |
| **Average order** | ₹1,575 |
| **Most expensive product** | ₹3,500 (Smart Watch) |
| **Cheapest product** | ₹600 (Wireless Mouse) |
| **Top ordered product** | ID 201, 5 units |
| **Product 201 sold in** | 2 orders |

- 👥 Two customers are named **Alice**, so the name filter returns 2 rows.
- 🗑️ The out-of-stock **USB Cable** was deleted, so 4 products remain.

> ⚠️ Sample data for learning only.

## 🚀 Getting Started

**Requires MySQL 8.0+ and MySQL Workbench (or the MySQL command line).**

**Option 1: MySQL Workbench**

1. 📂 Open **`Data Digger.sql`** in Workbench.
2. ▶️ Run the whole script (`Ctrl + Shift + Enter`).

**Option 2: Command line**

```bash
mysql -u root -p < "Data Digger.sql"
```

Run the script from the top, because the queries depend on the tables and data created before them. 🎉

## 📁 Project Files

```text
Data-Digger/
├── Data Digger.sql       # Database, tables and all 22 queries
├── 1_code_ss.png    # SQL code screenshot
├── 1_output_ss.png   # SQL Output screenshot
└── README.md
```

## 🎓 Learning Outcomes

`Database Design` • `CRUD Operations` • `WHERE Clause` • `ORDER BY` • `Aggregate Functions` • `GROUP BY` • `LIMIT`

---

<div align="center">

### 👨‍💻 Author

**Hiren RW**

[![GitHub](https://img.shields.io/badge/GitHub-hiren--rw-181717?style=for-the-badge&logo=github)](https://github.com/hiren-rw)

**🗄️ Dig into the data.**

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:0EA5E9,100:22D3EE&height=120&section=footer" width="100%" alt="Footer wave" />

</div>
