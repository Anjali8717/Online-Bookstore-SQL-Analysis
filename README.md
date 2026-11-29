# Online Bookstore Relational Database & Sales Analysis (SQL)

A relational database and business analytics project built in **PostgreSQL** to manage bookstore inventory, customer records, and order transactions while answering core retail and customer retention questions.

---

## Project Overview
This project models an end-to-end online bookstore database from scratch using normalized relational tables and enforces data integrity through primary and foreign key constraints[cite: 2]. On top of the schema, a structured suite of SQL queries extracts actionable insights around inventory levels, genre-level sales performance, pricing trends, and repeat customer behavior[cite: 3, 4].

---

## Database Schema

The database consists of three interconnected tables[cite: 2]:

| Table | Primary Key | Foreign Keys | Key Columns |
| :--- | :--- | :--- | :--- |
| **`Books`** | `Book_id` (`SERIAL`)[cite: 2] | — | `Title`, `Author`, `Genre`, `Published_year`, `Price`, `Stock`[cite: 2] |
| **`customers`** | `Customer_id` (`SERIAL`)[cite: 2] | — | `Name`, `Email`, `Phone`, `City`, `Country`[cite: 2] |
| **`orders`** | `Order_id` (`SERIAL`)[cite: 2] | `Customer_id` → `customers(Customer_id)`[cite: 2]<br>`Book_id` → `Books(Book_id)`[cite: 2] | `Order_date`, `Quantity`, `Total_amount`[cite: 2] |

---

## Key Business Questions Answered

### Foundational Operations & Inventory
* **Catalog & Geographic Filtering:** Retrieve books by specific genres (e.g., Fiction)[cite: 3], filter publications released after 1950[cite: 3], and segment customers by country (e.g., Canada)[cite: 3].
* **Time-Bound Order Tracking:** Isolate orders placed within specific monthly windows (e.g., November 2023) using `BETWEEN`[cite: 3].
* **Stock & Pricing Audits:** Calculate total available inventory across all titles (`SUM`)[cite: 3] and identify the highest-priced book in the catalog (`ORDER BY` + `LIMIT`)[cite: 3].

### Advanced Sales & Customer Retention Analytics
* **Genre-Wise Sales Volume:** Join `orders` and `Books` to calculate total units sold per genre (`JOIN` + `GROUP BY`)[cite: 4].
* **Category Pricing Benchmarks:** Compute average book prices within target genres such as Fantasy (`AVG`)[cite: 4].
* **Repeat Customer Identification:** Surface loyal customers who have placed at least two orders using multi-table joins and post-aggregation filtering (`HAVING COUNT(...) >= 2`)[cite: 4].
* **Top-Performing Titles:** Rank and identify the most frequently ordered books across all transactions[cite: 4].

---

## SQL Concepts & Tools Demonstrated
* **Database & Syntax:** PostgreSQL (`SERIAL`, `NUMERIC(10, 2)`, `VARCHAR`, `DATE`)[cite: 2]
* **DDL & Constraints:** `CREATE TABLE`, `DROP TABLE IF EXISTS`, `PRIMARY KEY`, `REFERENCES` (Foreign Keys)[cite: 2]
* **Querying & Filtering:** `SELECT`, `WHERE`, `BETWEEN`, `ORDER BY`, `LIMIT`[cite: 3]
* **Joins & Aggregations:** `INNER JOIN`, `SUM()`, `AVG()`, `COUNT()`, `GROUP BY`, `HAVING`[cite: 3, 4]

---

## How to Run
1. Open **pgAdmin** or any PostgreSQL client (`psql`).
2. Create a new database (e.g., `bookstore_db`).
3. Execute the table creation statements (`Books`, `customers`, `orders`) from the `.sql` script[cite: 2].
4. Import your CSV datasets into the corresponding tables (ensure `Books` and `customers` are loaded before `orders` to satisfy foreign key constraints)[cite: 2].
5. Run the analytical queries to view the results.
