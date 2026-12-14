# Task 3 – SQL for Data Analysis: E-Commerce Database

## 1. Project Overview

This project is part of the Data Analyst Internship – Task 3: SQL for Data Analysis.

The objective of this project is to use SQL queries to extract, manipulate, retrieve, and analyze structured data from an e-commerce database.

The project uses the Brazilian E-Commerce Public Dataset by Olist. The dataset provides information about customers, orders, products, sellers, payments, reviews, and geographical locations.

SQLite is used as the database engine, while Google Colab provides the environment for executing SQL queries and displaying analytical results.

The project demonstrates how SQL can be used to explore business data, identify patterns, summarize information, and generate meaningful insights.

## 2. Project Objectives

The main objectives are:

- Retrieve data from relational database tables.
- Filter records using SQL conditions.
- Sort and group data for analysis.
- Perform calculations using aggregate functions.
- Combine related tables using SQL JOIN operations.
- Write subqueries to perform advanced data analysis.
- Create reusable SQL views.
- Improve query execution using database indexes.
- Interpret query results to understand e-commerce business activities.

## 3. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Google Colab | Cloud-based notebook environment |
| SQLite | Relational database management |
| Python | Database connection and data handling |
| Pandas | Reading CSV files and displaying query results |
| SQL | Data extraction and analysis |
| GitHub | Project documentation and version control |

## 4. Dataset Description

**Dataset Name:** Brazilian E-Commerce Public Dataset by Olist

**Dataset Source:** Kaggle

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains multiple CSV files representing different aspects of an e-commerce business.

### Dataset Tables

| Table Name | Description |
|---|---|
| customers | Customer identification and location details |
| orders | Order information, status, and timestamps |
| order_items | Products purchased, prices, and freight values |
| products | Product details and category information |
| sellers | Seller identification and location details |
| order_payments | Payment types, installments, and payment values |
| order_reviews | Customer review scores and comments |
| geolocation | Geographical coordinates and location information |

These tables are imported into SQLite as separate relational database tables.

## 5. Database Setup and Data Import

The SQLite database is created using Python's built-in `sqlite3` library.

The Pandas library is used to read the CSV files and import their contents into SQLite tables.

The database connection allows SQL statements to be executed directly from Google Colab.

**Database Name:** `ecommerce.db`

**Database Tables:** 8 tables

## 6. SQL Concepts Implemented

### 6.1 Basic SQL Queries

The following commands are used to retrieve and organize information:

- **SELECT:** Retrieve specific columns from database tables.
- **WHERE:** Filter records based on specified conditions.
- **ORDER BY:** Sort records in ascending or descending order.
- **GROUP BY:** Group records based on common values.

### 6.2 Aggregate Functions

Aggregate functions are used to calculate business metrics.

- **COUNT():** Count the total number of records.
- **SUM():** Calculate the total payment value.
- **AVG():** Calculate the average payment amount.
- **MIN():** Identify the minimum payment value.
- **MAX():** Identify the maximum payment value.

### 6.3 SQL JOIN Operations

JOIN operations combine information from multiple related tables.

- **INNER JOIN:** Retrieve records with matching values in both tables.
- **LEFT JOIN:** Retrieve all records from the left table and matching records from the right table.
- **RIGHT JOIN:** Retrieve all records from the right table and matching records from the left table.

Examples in this project include joining customers with orders and orders with order items.

### 6.4 Subqueries

Subqueries are SQL queries nested inside another query.

They are used to:

- Identify payments greater than the average payment value.
- Find products with prices above the average price.
- Retrieve customers who have placed orders.
- Identify products with the highest purchase price.

### 6.5 SQL Views

Views are created to store reusable SQL query definitions.

The project includes:

**Customer Orders View**
- Combines customer information with order details.
- Helps retrieve customer order information.

**Payment Summary View**
- Groups payment information by payment type.
- Calculates payment count, total amount, and average amount.

### 6.6 Indexing and Query Optimization

Indexes are created to improve data retrieval for frequently searched columns.

The following indexes are implemented:

- `idx_orders_customer` – Index on customer ID in the orders table.
- `idx_order_items_order` – Index on order ID in the order items table.
- `idx_order_items_product` – Index on product ID in the order items table.

The `EXPLAIN QUERY PLAN` command is used to inspect how SQLite executes a query.

## 7. Project Workflow

The project follows these steps:

1. Selected the Brazilian E-Commerce dataset.
2. Downloaded the dataset from Kaggle.
3. Uploaded the CSV files into Google Colab.
4. Imported Python libraries and established a SQLite connection.
5. Created database tables from the CSV files.
6. Verified table creation and explored the database.
7. Executed basic SQL queries.
8. Applied aggregate functions to calculate business metrics.
9. Performed JOIN operations across related tables.
10. Implemented subqueries for advanced analysis.
11. Created SQL views for reusable analysis.
12. Created indexes and examined query execution plans.
13. Prepared the SQL query file and documented the project.

## 8. Business Analysis Areas

The SQL queries support analysis of the following areas:

- **Order Analysis:** Understanding order statuses and order volumes.
- **Customer Analysis:** Exploring customer locations and order activity.
- **Payment Analysis:** Understanding payment methods and transaction values.
- **Product Analysis:** Exploring product prices and purchase details.
- **Business Performance:** Summarizing payment amounts and order information.
- **Database Performance:** Understanding how indexes affect query execution plans.

## 9. Project Deliverables

The final project contains:

| File | Description |
|---|---|
| `Task3_SQL_Data_Analysis.ipynb` | Google Colab notebook containing SQL queries and execution outputs |
| `Task3_SQL_Queries.sql` | Collection of SQL queries implemented in the project |
| `README.md` | Project documentation |
| Dataset CSV files | Original e-commerce dataset files |
| Screenshots | Evidence of SQL execution and outputs, if included |

## 10. Google Colab Notebook

The SQL analysis is performed using Google Colab.

**Notebook Link:**https://colab.research.google.com/drive/1m5ogSYo18p6pIvPlMvHK-lDw6g4UAxpq?usp=sharing


The notebook contains database setup, CSV imports, SQL query execution, and displayed results.

## 11. Key Learning Outcomes

Through this project, the following skills were practiced:

- Understanding relational database structures.
- Writing SQL queries to retrieve and filter records.
- Using aggregate functions for numerical analysis.
- Combining multiple tables through JOIN operations.
- Applying subqueries to solve analytical problems.
- Creating and querying SQL views.
- Using indexes to support efficient data retrieval.
- Inspecting query execution plans.
- Integrating SQLite with Python and Google Colab.

## 12. Conclusion

This project demonstrates the practical application of SQL in e-commerce data analysis.

By working with a multi-table relational dataset, different SQL concepts were implemented to retrieve, filter, summarize, and combine structured information.

The project provided hands-on experience with database operations, analytical queries, reusable views, and query optimization.

It demonstrates how SQL can support data analysis by converting raw structured data into useful business information.

---

**Project:** SQL for Data Analysis  
**Internship Task:** Task 3  
**Database:** SQLite  
**Environment:** Google Colab  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist  
**Repository:** Task-3-SQL-Data-Analysis
