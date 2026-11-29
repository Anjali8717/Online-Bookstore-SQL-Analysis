# Online Bookstore Relational Database & Sales Analysis (SQL)

A relational database and business analytics project built in **PostgreSQL** to manage bookstore inventory, customer records, and order transactions while answering core retail and customer retention questions.

---

## Project Overview
This project models an end-to-end online bookstore database from scratch using normalized relational tables and enforces data integrity through primary and foreign key constraints. On top of the schema, a structured suite of SQL queries extracts actionable insights around inventory levels, genre-level sales performance, pricing trends, and repeat customer behavior.

---

## Database Schema

The database consists of three interconnected tables:

| Table | Primary Key | Foreign Keys | Key Columns |
| :--- | :--- | :--- | :--- |
| **`Books`** | `Book_id` (`SERIAL`) | — | `Title`, `Author`, `Genre`, `Published_year`, `Price`, `Stock` |
| **`customers`** | `Customer_id` (`SERIAL`) | — | `Name`, `Email`, `Phone`, `City`, `Country` |
| **`orders`** | `Order_id` (`SERIAL`) | `Customer_id` → `customers(Customer_id)`<br>`Book_id` → `Books(Book_id)` | `Order_date`, `Quantity`, `Total_amount` |

---

## Key Business Questions Answered

### Foundational Operations & Inventory
* **Catalog & Geographic Filtering:** Retrieve books by specific genres (e.g., Fiction), filter publications released after 1950[cite: 3], and segment customers by country (e.g., Canada).
* **Time-Bound Order Tracking:** Isolate orders placed within specific monthly windows (e.g., November 2023) using `BETWEEN`.
* **Stock & Pricing Audits:** Calculate total available inventory across all titles (`SUM`) and identify the highest-priced book in the catalog (`ORDER BY` + `LIMIT`).

### Advanced Sales & Customer Retention Analytics
* **Genre-Wise Sales Volume:** Join `orders` and `Books` to calculate total units sold per genre (`JOIN` + `GROUP BY`).
* **Category Pricing Benchmarks:** Compute average book prices within target genres such as Fantasy (`AVG`).
* **Repeat Customer Identification:** Surface loyal customers who have placed at least two orders using multi-table joins and post-aggregation filtering (`HAVING COUNT(...) >= 2`).
* **Top-Performing Titles:** Rank and identify the most frequently ordered books across all transactions.

---

## SQL Concepts & Tools Demonstrated
* **Database & Syntax:** PostgreSQL (`SERIAL`, `NUMERIC(10, 2)`, `VARCHAR`, `DATE`)
* **DDL & Constraints:** `CREATE TABLE`, `DROP TABLE IF EXISTS`, `PRIMARY KEY`, `REFERENCES` (Foreign Keys)
* **Querying & Filtering:** `SELECT`, `WHERE`, `BETWEEN`, `ORDER BY`, `LIMIT`
* **Joins & Aggregations:** `INNER JOIN`, `SUM()`, `AVG()`, `COUNT()`, `GROUP BY`, `HAVING`

---
