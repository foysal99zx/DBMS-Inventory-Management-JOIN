# DBMS Group Project — JOIN Queries

**Project:** Inventory and Stock Management System  
**Group:** 8  
**Database:** MySQL  
**Course:** Database Management System (CSE 205)

## About
This repository contains the JOIN-related SQL queries from the Group 8 DBMS project.

## Files
- `join_queries.sql` — JOIN queries Q4–Q11 and Q16 from the project report.

## JOIN types demonstrated
- `INNER JOIN` — returns matching rows from both tables.
- `LEFT JOIN` — keeps every row from the left table, even when there is no match.
- `RIGHT JOIN` — keeps every row from the right table, even when there is no match.
- Multiple-table JOIN — combines related tables to prepare reports and invoices.

## Queries included
| Query | Purpose | JOIN |
|---|---|---|
| Q4 | Products per category | LEFT JOIN |
| Q5 | Categories with more than 3 products | INNER JOIN |
| Q6 | Products with category names | INNER JOIN |
| Q7 | Units sold per product, including unsold products | LEFT JOIN |
| Q8 | Purchases per supplier, including suppliers with none | RIGHT JOIN |
| Q9 | Invoice for sale 1 | Multiple JOINs |
| Q10 | Purchase history of supplier 1 | Multiple JOINs |
| Q11 | Products with low stock | INNER JOIN |
| Q16 | Product-wise inventory report | INNER JOIN + LEFT JOINs |

## How to run
1. Create the project database and tables using the main project SQL script.
2. Make sure the database is named `inventory_db`.
3. Open `join_queries.sql` in MySQL Workbench or MySQL Command Line Client.
4. Run the queries.

**Note:** These queries depend on the tables and sample data created by the main Inventory and Stock Management System project. This file alone does not create the database or insert sample data.
