# Chinook SQL Sales Analysis

---

## 📋 Project Overview

This project is about analyzing product sales data from the **Chinook Database**, which represents a digital music store. The goal was to answer key business questions using SQL queries, such as:

- Which products (tracks) are the best-selling?
- How much revenue is generated in different regions (countries)?
- How does sales performance change over time on a monthly basis?
- How to rank the top-selling products by revenue using advanced SQL functions.

---

## 🛠 Tools and Technologies Used

- **SQLite**: A lightweight database system used to store and query the Chinook data.
- **DB Browser for SQLite**: A user-friendly software tool to open the database, write, and execute SQL queries.
- **SQL (Structured Query Language)**: The language used to communicate with the database and extract meaningful information.

---

## 🔗 Dataset Source

The Chinook Database used in this project was downloaded from [Kaggle - Chinook Database](https://www.kaggle.com/datasets/lerocha/chinook-database).

---

## 🔍 Understanding the Data

The Chinook Database contains multiple tables representing different parts of the music store, such as:

- **Tracks**: Songs available for sale.
- **Albums**: Collections of tracks.
- **Artists**: Creators of albums.
- **Invoices**: Records of customer purchases.
- **Invoice Lines**: Details of each track sold in an invoice.

To analyze sales, it is essential to combine information from these tables. For example, to find the top-selling tracks, you need to link sales records (invoices) with track details and artist information.

---

## 🧠 Step-by-Step Problem Solving Approach

### 1. Identify the Business Questions

Before writing any queries, I clearly defined what I needed to find out:

- What are the most popular products by quantity sold and revenue?
- Which regions bring the most revenue?
- How do sales perform over time?
- How can I rank products by revenue?

### 2. Explore the Database Structure

I examined the tables and relationships in the Chinook database to understand where relevant data lives and how tables connect. For example:

- Sales data is split between invoices and invoice lines.
- Product info is stored in tracks, albums, and artists.

### 3. Write Queries Using JOINs

Since sales data and product data are in different tables, I used **JOINs** to combine them. JOINs allow me to link tables on related columns, such as matching track IDs or invoice IDs.

### 4. Aggregate Data with GROUP BY

To calculate total units sold or total revenue, I used aggregation functions like `SUM()` and grouped data by product, country, or month. This step transforms raw sales data into meaningful summaries.

### 5. Order and Filter Results

To highlight the top sellers or top revenue regions, I sorted results in descending order and limited outputs to the top 10 or relevant number of rows.

### 6. Apply Window Functions for Ranking

I used SQL’s **window function** `RANK()` to assign ranks to tracks based on revenue, allowing me to see their relative performance without losing any details.

### 7. Test and Verify

I ran the queries in **DB Browser for SQLite**, checked if results made sense, and adjusted queries if necessary to improve accuracy.

---

## 🤝 Why This Approach Works

- **Joining tables** lets us combine scattered information into a single, meaningful view.
- **Aggregations** help summarize large amounts of data into actionable insights.
- **Ordering and limiting** allow us to focus on the most important results.
- **Window functions** add powerful analytical capabilities like ranking, without complicating the results.

---

## 🚀 How to Use This Project

1. Open the Chinook database file (`chinook.db`) with DB Browser for SQLite.
2. Open the SQL queries one by one in the query editor.
3. Run the queries to see results answering each business question.
4. Export results if needed for reporting or further analysis.

## 🙋‍♀️ Author

Made with 💻 and ☕ by [Chaimae Binjach](https://github.com/ChaimaeBinjach)  
Feel free to ⭐ the repo or contribute!
