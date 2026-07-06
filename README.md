---

# 🛍️ Retail Sales Analysis using SQL

A complete SQL project that demonstrates data cleaning, database creation, exploratory data analysis, and business insight generation using a retail sales dataset containing **2,000 transactions**.

The project showcases practical SQL skills required for Data Analyst roles by solving real-world business questions using MySQL.

---

## 📌 Project Overview

This project analyzes retail sales data to uncover customer behavior, product performance, sales trends, and revenue insights.

The workflow includes:

* Importing CSV data into MySQL
* Data cleaning and preprocessing
* Exploratory Data Analysis (EDA)
* Business-focused SQL queries
* Aggregate functions
* Window functions
* Ranking and analytical queries

---

## 📂 Dataset

**Rows:** 2,000

**Columns:** 11

| Column          | Description             |
| --------------- | ----------------------- |
| transactions_id | Transaction ID          |
| sale_date       | Date of purchase        |
| sale_time       | Time of purchase        |
| customer_id     | Customer identifier     |
| gender          | Customer gender         |
| age             | Customer age            |
| category        | Product category        |
| quantity        | Units purchased         |
| price_per_unit  | Product price           |
| cogs            | Cost of goods sold      |
| total_sale      | Total transaction value |

---

## 🛠️ Technologies Used

* MySQL
* SQL Workbench
* CSV Dataset
* Microsoft Excel (for preprocessing)

---

## 📊 Project Workflow

### 1. Data Preparation

* Converted date format into SQL-compatible format
* Created database and table
* Imported CSV using SQL Import Wizard
* Checked for missing values
* Removed incomplete records
* Verified cleaned dataset

---

### 2. Exploratory Data Analysis

Performed SQL queries to answer business questions such as:

* Sales made on a specific date
* High-value transactions
* Monthly sales analysis
* Category-wise revenue
* Customer demographics
* Gender-wise purchasing behavior
* Product category performance
* Sales by shift (Morning/Afternoon/Evening)

---

### 3. Advanced SQL Concepts

Implemented:

* GROUP BY
* ORDER BY
* HAVING
* Aggregate Functions
* COUNT(DISTINCT)
* Window Functions
* PARTITION BY
* RANK()
* Date Functions
* LIMIT

---

## 📈 Business Questions Solved

* Retrieve sales made on a particular date
* Find clothing purchases with quantity ≥ 4
* Calculate total revenue by category
* Find average customer age by category
* Identify transactions above ₹1000
* Count transactions by gender and category
* Top 5 customers by total spending
* Number of unique customers per category
* Best-selling month in each year
* Category generating the highest revenue
* Peak sales month overall
* Morning vs Evening sales comparison
* Dominant gender-category purchasing pattern

---

## 💡 Key Skills Demonstrated

* SQL Data Cleaning
* Database Design
* Data Import
* Exploratory Data Analysis
* Business Intelligence
* Aggregate Analysis
* Window Functions
* Ranking
* Data Transformation
* Analytical Thinking

---

## 📷 Sample Queries

```sql
SELECT category,
       SUM(total_sale) AS revenue
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;
```

```sql
SELECT customer_id,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

```sql
SELECT gender,
       category,
       COUNT(transactions_id) AS transactions
FROM retail_sales
GROUP BY gender, category;
```

---

## 🎯 Learning Outcomes

Through this project, I gained hands-on experience in:

* Writing optimized SQL queries
* Cleaning and transforming raw data
* Extracting actionable business insights
* Using advanced SQL features like window functions and ranking
* Solving real-world retail analytics problems

---

## ⭐ If you found this project useful, consider giving it a star!
