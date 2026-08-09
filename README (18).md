<div align="center">

# -- ! Data Transformer — Relational Database Management System ! --
### *A Multi-Table SQL Project for Customer, Order & Employee Data Analysis*

[![SQL](https://img.shields.io/badge/SQL-Queries-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![MySQL](https://img.shields.io/badge/MySQL-Database-00758F?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![DDL](https://img.shields.io/badge/DDL-Schema%20Design-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://dev.mysql.com/doc/)
[![Joins](https://img.shields.io/badge/Joins-INNER%20%2F%20LEFT%20%2F%20RIGHT%20%2F%20FULL-4CAF50?style=for-the-badge&logo=sqlite&logoColor=white)](https://dev.mysql.com/doc/)
[![Window Functions](https://img.shields.io/badge/Window%20Functions-SUM%20%2F%20RANK-9C27B0?style=for-the-badge&logo=googleanalytics&logoColor=white)](https://dev.mysql.com/doc/)
[![String & Date Functions](https://img.shields.io/badge/Functions-String%20%2F%20Date-E91E63?style=for-the-badge&logo=airtable&logoColor=white)](https://dev.mysql.com/doc/)

<br/>

> *"Raw data becomes insight the moment you join, filter, and transform it — that's exactly what Data Transformer does."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [🧱 Schema Design — `DataTransformer`](#-schema-design--datatransformer)
- [🖥️ Example Query Output](#️-example-query-output)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)
- [🙏 Acknowledgements](#-acknowledgements)

---

## 📌 Overview

**Data Transformer** is a relational database project built entirely in raw SQL that models a small customer-order-employee tracking system. It defines three interconnected tables — **Customers**, **Orders**, and **Employees** — and walks through joins, subqueries, date/string transformations, window functions, and conditional logic to turn raw rows into usable business insight.

This project is designed to:
- Demonstrate how to design a relational schema with a **primary/foreign key** relationship between `Customers` and `Orders`
- Practice all four join types — **INNER**, **LEFT**, **RIGHT**, and **FULL OUTER** (via `UNION`)
- Apply **subqueries** to filter records above an aggregate threshold (average order amount, average salary)
- Use **date functions** (`YEAR()`, `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()`) to extract and reformat dates
- Use **string functions** (`CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()`) to clean and transform text
- Apply **window functions** (`SUM() OVER`, `RANK() OVER`) for running totals and ranking
- Use **CASE statements** to categorize orders and employee salaries

---

## 🎯 Problem Statement

> **Objective:** Design and implement a relational database named `DataTransformer` that tracks customers, their orders, and company employees — then write SQL queries that join, filter, transform, and rank the data to answer real analytical questions.

| 📂 Feature | 📄 Type | 🔍 Description |
|------------|---------|----------------|
| Customer Management | Core | Store customer name, email, and registration date |
| Order Management | Core | Track orders per customer with date and total amount |
| Employee Records | Core | Maintain employee department, hire date, and salary |
| Join Analysis | Core | Combine customer and order data using all join types |
| Subquery Filtering | Core | Isolate above-average orders and salaries |
| Date & String Transformation | Core | Extract date parts, format dates, clean and reformat text |
| Window Functions | Core | Running totals and rank-based ordering |
| Conditional Categorization | Core | `CASE`-based discount tiers and salary bands |

The goal is to demonstrate **practical SQL data transformation** — from raw joins to analytical window functions — entirely through hand-written SQL.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🗄️ **Three Linked Tables** | `Customers`, `Orders`, and `Employees`, with `Orders` tied to `Customers` via foreign key |
| 🔗 **All Four Join Types** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and a `UNION`-based `FULL OUTER JOIN` |
| 🔍 **Aggregate Subqueries** | Orders above average `TotalAmount` and employees above average `Salary` |
| 📅 **Date Functions** | `YEAR()`, `MONTH()`, `DATEDIFF()`, and `DATE_FORMAT()` on `OrderDate` |
| ✂️ **String Functions** | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, and `TRIM()` on customer names and emails |
| 📊 **Window Functions** | `SUM() OVER (ORDER BY ...)` for a running order total and `RANK() OVER (ORDER BY ...)` for order ranking |
| 🧮 **CASE-Based Categorization** | Discount tiers by `TotalAmount` and salary bands (`High` / `Medium` / `Low`) by `Salary` |

---

## 🏗️ Project Structure

```
📦 data-transformer/
│
├── 🗃️ project_2.sql         ← Full SQL script: schema creation + queries
│
└── 📄 README.md             ← Project documentation
```

---

## 🔄 Project Workflow

```
Start
  │
  ▼
┌───────────────────────────┐
│  CREATE DATABASE          │  DataTransformer
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Customers    │
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Orders       │──FK──▶ Customers.customerID
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Employees    │
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────────────────────────────────────┐
│   JOINS → SUBQUERIES → DATE/STRING FUNCTIONS →              │
│   WINDOW FUNCTIONS → CASE CATEGORIZATION                    │
└─────────────────────────────┬───────────────────────────────┘
                               │
                               ▼
                      Reporting Queries
        (running totals, rankings, discount & salary tiers)
                               │
                               ▼
                             Done ✅
```

---

## 🧱 Schema Design — `DataTransformer`

The database contains three tables, with `Orders` linked to `Customers` by a foreign key:

```sql
CREATE TABLE Customers (
    customerID INT PRIMARY KEY,
    FristName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    customerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (customerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FristName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);
```

| Table | Primary Key | Foreign Key(s) | Purpose |
|-------|-------------|-----------------|---------|
| 👤 **Customers** | `customerID` | — | Stores customer name, email, and registration date |
| 🧾 **Orders** | `OrderID` | `customerID → Customers` | Tracks each order's date, customer, and total amount |
| 🧑‍💼 **Employees** | `EmployeeID` | — | Stores employee department, hire date, and salary |

| Concept | Where it's used |
|---------|-----------------|
| 🔑 **Primary Keys** | Every table has a dedicated `INT PRIMARY KEY` |
| 🔗 **Foreign Keys** | `Orders.customerID` references `Customers.CustomerID` |
| 📅 **Date Handling** | `OrderDate` / `RegistrationDate` / `HireDate` use the `DATE` type; parsed with `YEAR()`, `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()` |
| 💵 **Precision Types** | `DECIMAL(10,2)` used for all monetary columns (`TotalAmount`, `Salary`) |
| ✂️ **String Functions** | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` applied to name and email fields |
| 📊 **Window Functions** | `SUM() OVER (ORDER BY OrderDate)` for running totals; `RANK() OVER (ORDER BY TotalAmount DESC)` for ranking |
| 🧮 **CASE Logic** | Discount tiering on `Orders.TotalAmount`; salary banding on `Employees.Salary` |

---

## 🖥️ Example Query Output

```sql
-- INNER JOIN: Orders matched with their Customers
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FristName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.customerID = c.customerID;

+---------+------------+-------------+------------+-----------+----------+----------------------+
| OrderID | OrderDate  | TotalAmount | CustomerID | FristName | LastName | Email                |
+---------+------------+-------------+------------+-----------+----------+----------------------+
|     101 | 2023-07-01 |      150.50 |          1 | John      | Doe      | john.doe@gmail.com   |
|     102 | 2023-07-03 |      200.75 |          2 | Jane      | Smith    | jane.smith@gmail.com |
+---------+------------+-------------+------------+-----------+----------+----------------------+

-- Subquery: Orders above the average TotalAmount
SELECT c.customerID, c.FristName, c.LastName, o.TotalAmount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.customerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);

+------------+-----------+----------+-------------+
| customerID | FristName | LastName | TotalAmount |
+------------+-----------+----------+-------------+
|          2 | Jane      | Smith    |      200.75 |
+------------+-----------+----------+-------------+

-- Window Function: Running total of order amounts
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate) AS RunningTotal
FROM Orders;

+---------+------------+-------------+--------------+
| OrderID | OrderDate  | TotalAmount | RunningTotal |
+---------+------------+-------------+--------------+
|     101 | 2023-07-01 |      150.50 |       150.50 |
|     102 | 2023-07-03 |      200.75 |       351.25 |
+---------+------------+-------------+--------------+

-- CASE: Employee salary categorization
SELECT EmployeeID, FristName, LastName, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;

+------------+-----------+----------+----------+----------------+
| EmployeeID | FristName | LastName | Salary   | SalaryCategory |
+------------+-----------+----------+----------+----------------+
|          1 | Mark      | Johnson  | 60000.00 | High           |
|          2 | Susan     | Lee      | 50000.00 | Medium         |
+------------+-----------+----------+----------+----------------+
```

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🗄️ **MySQL** | 8.0+ | Relational database engine used to run the schema and queries |
| 🐬 **SQL (DDL)** | Standard | `CREATE DATABASE`, `CREATE TABLE`, `FOREIGN KEY` constraints |
| 🧾 **SQL (DML)** | Standard | `INSERT`, `SELECT` across all three tables |
| 🔗 **Joins** | Standard | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `UNION`-based `FULL OUTER JOIN` |
| 🔍 **Subqueries** | Standard | Correlated `AVG()` comparisons for orders and salaries |
| 📅 **Date Functions** | Built-in | `YEAR()`, `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()` |
| ✂️ **String Functions** | Built-in | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| 📊 **Window Functions** | Built-in | `SUM() OVER (...)`, `RANK() OVER (...)` |
| 🧮 **CASE Expressions** | Standard | Discount and salary-band categorization |

---

## 📈 Results & Insights

Running the script end-to-end produces:

- ✅ **Relational Schema** — `Orders` correctly linked to `Customers` via foreign key
- 🔗 **Complete Join Coverage** — inner, left, right, and full outer join behavior demonstrated on the same data
- 🔍 **Threshold Filtering** — subqueries correctly isolate above-average orders and salaries
- 📅 **Date Transformation** — order dates broken into year/month, formatted, and diffed against the current date
- ✂️ **Text Cleanup** — names concatenated, replaced, cased, and emails trimmed
- 📊 **Analytical Ranking** — running totals and rank ordering computed via window functions
- 🧮 **Business Categorization** — orders tiered by discount eligibility, employees banded by salary level

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🔗 **Referential Integrity** | Foreign key ties every order to a valid customer |
| 📚 **Educational** | Covers joins, subqueries, date/string functions, window functions, and `CASE` logic in one script |
| 🧾 **Real-World Modeling** | Mirrors a simple sales-and-staff reporting backend |
| 📊 **Analytical Depth** | Window functions (`SUM() OVER`, `RANK() OVER`) go beyond basic CRUD into reporting |
| 🧪 **Extensible** | Easy to add more tables (e.g. `Products`, `Departments`) or additional transformation queries |

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

```
MIT License — Free to use, modify, and distribute with attribution.
```

---

## 👤 Author

<div align="center">

### Pransu Patel

[![GitHub](https://img.shields.io/badge/GitHub-PransuPatel-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/PransuPatel)

> *"Every transformation starts with a clean join — and ends with an insight."*

**🎓 Role:** SQL Developer | Programming Enthusiast \
**📍 Location:** Surat, India \
**🛠️ Skills:** SQL · MySQL · Joins & Subqueries · Data Transformation & Window Functions

</div>

---

## 🙏 Acknowledgements

Special thanks to the following resources and communities that made this project possible:

- 📚 [MySQL Official Documentation](https://dev.mysql.com/doc/) — Official MySQL reference
- 📚 [MySQL Date and Time Functions](https://dev.mysql.com/doc/refman/8.0/en/date-and-time-functions.html) — Reference for `YEAR()`, `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()`
- ✂️ [MySQL String Functions](https://dev.mysql.com/doc/refman/8.0/en/string-functions.html) — Reference for `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()`
- 📊 [MySQL Window Functions](https://dev.mysql.com/doc/refman/8.0/en/window-functions.html) — Reference for `SUM() OVER` and `RANK() OVER`
- 💬 [Stack Overflow Community](https://stackoverflow.com/) — Problem-solving support

---

<div align="center">

---

*Made with ❤️ and Foreign Keys — Last updated: 09 August, 2026*

</div>
