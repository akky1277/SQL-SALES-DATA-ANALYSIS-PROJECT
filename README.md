# SQL Sales Data Analysis Project

A beginner-friendly SQL project that analyzes a fictional retail sales dataset.
Built to demonstrate core SQL skills for a data analyst portfolio.

---

## Project Overview

This project simulates a real-world sales analysis workflow. Using a structured
relational database with three tables — **customers**, **products**, and **orders** —
I wrote SQL queries to extract meaningful business insights from raw sales data.

The goal is to answer questions like:
- Which customers spend the most?
- Which product categories generate the highest revenue?
- How does revenue trend month over month?

---

## Tools Used

| Tool | Purpose |
|------|---------|
| MySQL | Writing and running all SQL queries |
| MySQL Workbench | GUI for database management |
| GitHub | Version control and project sharing |

---

## Project Structure

```
sql-sales-analysis/
│
├── dataset.csv      ← Raw sales data (30 rows)
├── schema.sql       ← Table definitions + sample data inserts
├── queries.sql      ← All analysis queries with comments
└── README.md        ← Project documentation
```

---

## Dataset Description

The dataset represents 5 months of retail sales data (January – May 2024)
with 30 orders across 10 customers and 30 products.

| Column | Description |
|--------|-------------|
| `order_id` | Unique identifier for each order |
| `customer_id` | Unique identifier for each customer |
| `customer_name` | Full name of the customer |
| `product_name` | Name of the product purchased |
| `category` | Product category (Electronics, Furniture, Stationery) |
| `sales` | Revenue from the order (USD) |
| `quantity` | Number of units purchased |
| `order_date` | Date the order was placed |

---

## How to Run This Project

1. Open **MySQL Workbench** (or any MySQL client)
2. Run `schema.sql` first — this creates the tables and inserts the sample data
3. Run any query from `queries.sql` to see the results
4. The `dataset.csv` file can also be imported into Excel or Google Sheets for reference

---

## Key SQL Analysis Performed

### Basic Queries
- Retrieved all records using `SELECT *`
- Filtered high-value orders using `WHERE sales > 100`
- Sorted orders by date and sales amount using `ORDER BY`

### Aggregate Functions
- Calculated **total revenue**: `SUM(sales)`
- Calculated **average order value**: `AVG(sales)`
- Counted total orders: `COUNT(order_id)`
- Found the highest and lowest single orders: `MAX()` and `MIN()`

### GROUP BY Analysis
- Summarized **total sales per customer**
- Summarized **total revenue by product category**
- Analyzed **monthly order volume and revenue**

### Advanced Queries
- Identified the **top 5 customers** by total spending
- Identified the **top 5 best-selling products** by revenue
- Used `HAVING` to filter customers with more than 2 orders
- Calculated each **category's % share of total revenue** using a subquery

### JOIN Queries
- Combined all three tables for full order details (`INNER JOIN`)
- Used `LEFT JOIN` to include customers with no orders
- Found all orders above the average sales value using a subquery

---

## Key Insights

1. **Electronics is the top revenue category**, contributing roughly 40% of total
   sales — driven by high-ticket items like the Standing Desk and Ergonomic Chair.

2. **Alice Johnson and David Brown are the highest-value customers**, each placing
   multiple orders across different categories.

3. **January had the highest number of orders**, with revenue tapering slightly
   in February before picking up again in March and April.

4. **Furniture items have the highest average order value**, even though Stationery
   products are ordered more frequently in terms of quantity.

5. **More than half of all customers placed repeat orders**, suggesting good
   customer retention within this 5-month period.

---

## Learning Outcomes

By completing this project, I practised:

- Writing clean, readable SQL with proper formatting and comments
- Using `SELECT`, `WHERE`, `ORDER BY`, and `LIMIT` for data retrieval
- Applying aggregate functions: `SUM`, `AVG`, `COUNT`, `MAX`, `MIN`
- Grouping and summarizing data with `GROUP BY` and `HAVING`
- Combining multiple tables using `INNER JOIN` and `LEFT JOIN`
- Writing subqueries to answer comparative questions
- Designing a normalized relational database schema

---

## Author

**[Your Name]**  
Aspiring Data Analyst  
[LinkedIn](https://linkedin.com) · [GitHub](https://github.com)

---

*This project was created for learning and portfolio purposes.*
