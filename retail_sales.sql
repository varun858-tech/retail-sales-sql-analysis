-- =======================================================
-- RETAIL SALES ANALYSIS PROJECT
-- =======================================================

-- -------------------------------------------------------
-- SECTION 1: DATABASE & STAGING TABLE CREATION
-- -------------------------------------------------------
CREATE DATABASE retail_sales_db;
USE retail_sales_db;

DROP TABLE IF EXISTS retail_sales;

-- Creating a staging table with VARCHAR to prevent import errors
CREATE TABLE retail_sales (
    transactions_id VARCHAR(50), 
    sale_date VARCHAR(50),
    sale_time VARCHAR(50),
    customer_id VARCHAR(50), 
    gender VARCHAR(50),
    age VARCHAR(50),
    category VARCHAR(50),
    quantity VARCHAR(50), 
    price_per_unit VARCHAR(50),
    cogs VARCHAR(50),
    total_sale VARCHAR(50)
);

-- -------------------------------------------------------
-- SECTION 2: DATA CLEANING & TYPE CASTING
-- -------------------------------------------------------

-- Disable safe updates to allow bulk transformations
SET SQL_SAFE_UPDATES = 0;

-- Convert empty strings to actual SQL NULL values
UPDATE retail_sales
SET 
    transactions_id = NULLIF(transactions_id, ''),
    customer_id = NULLIF(customer_id, ''),
    age = NULLIF(age, ''),
    quantity = NULLIF(quantity, ''),
    price_per_unit = NULLIF(price_per_unit, ''),
    cogs = NULLIF(cogs, ''),
    total_sale = NULLIF(total_sale, '');

-- Remove rows containing any NULL values to ensure data integrity
DELETE FROM retail_sales 
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;

-- Convert columns from VARCHAR to their proper analytical data types
ALTER TABLE retail_sales
    MODIFY transactions_id INT, 
    MODIFY sale_date DATE,
    MODIFY sale_time TIME,
    MODIFY customer_id INT, 
    MODIFY age INT,
    MODIFY quantity INT, 
    MODIFY price_per_unit FLOAT,
    MODIFY cogs FLOAT,
    MODIFY total_sale FLOAT;
    
-- Lock down the table by setting the Primary Key
ALTER TABLE retail_sales
ADD PRIMARY KEY (transactions_id);


-- -------------------------------------------------------
-- SECTION 3: DATA EXPLORATION
-- -------------------------------------------------------

-- How many valid sales records do we have after cleaning?
SELECT COUNT(*) AS total_sales 
FROM retail_sales;

-- How many unique customers do we have?
SELECT COUNT(DISTINCT customer_id) AS unique_cust 
FROM retail_sales;


-- -------------------------------------------------------
-- SECTION 4: CORE BUSINESS QUESTIONS (Q1 - Q10)
-- -------------------------------------------------------

-- Q.1: Retrieve all columns for sales made on '2022-11-05'
SELECT * FROM retail_sales 
WHERE sale_date = '2022-11-05';

-- Q.2: Retrieve all transactions where the category is 'Clothing' and the quantity sold is >= 4 in Nov-2022
SELECT * FROM retail_sales 
WHERE category = 'Clothing' 
  AND quantity >= 4 
  AND YEAR(sale_date) = 2022 
  AND MONTH(sale_date) = 11;

-- Q.3: Calculate the total sales (total_sale) for each category.
SELECT 
    category, 
    SUM(total_sale) AS total_sales 
FROM retail_sales 
GROUP BY category;

-- Q.4: Find the average age of customers who purchased items from the 'Beauty' category.
SELECT ROUND(AVG(age), 2) AS avg_age 
FROM retail_sales 
WHERE category = 'Beauty';

-- Q.5: Find all transactions where the total_sale is greater than 1000.
SELECT * FROM retail_sales 
WHERE total_sale > 1000;

-- Q.6: Find the total number of transactions made by each gender in each category.
SELECT 
    category, 
    gender, 
    COUNT(transactions_id) AS transactions 
FROM retail_sales 
GROUP BY category, gender 
ORDER BY category;

-- Q.7: Calculate the average sale for each month. Find out best-selling month in each year.
WITH MonthlySales AS (
    SELECT 
        YEAR(sale_date) AS sale_year,
        MONTH(sale_date) AS sale_month, 
        ROUND(AVG(total_sale), 2) AS avg_sale,
        RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY ROUND(AVG(total_sale), 2) DESC) AS rank_num
    FROM retail_sales
    GROUP BY 1, 2
)
SELECT 
    sale_year,
    sale_month, 
    avg_sale
FROM MonthlySales
WHERE rank_num = 1;

-- Q.8: Find the top 5 customers based on the highest total sales.
SELECT 
    customer_id, 
    SUM(total_sale) AS total_sales 
FROM retail_sales 
GROUP BY 1 
ORDER BY 2 DESC 
LIMIT 5;

-- Q.9: Find the number of unique customers who purchased items from each category.
SELECT 
    category, 
    COUNT(DISTINCT customer_id) AS cust 
FROM retail_sales 
GROUP BY 1;

-- Q.10: Create shifts and count number of orders (Morning <12, Afternoon 12-17, Evening >17).
WITH hourly_sale AS (
    SELECT *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT 
    shift,
    COUNT(*) AS total_orders    
FROM hourly_sale
GROUP BY shift;


-- -------------------------------------------------------
-- SECTION 5: ADVANCED BUSINESS INSIGHTS (Q11 - Q15)
-- -------------------------------------------------------

-- Q.11: Which category drives the highest revenue?
SELECT 
    category, 
    SUM(total_sale) AS revenue 
FROM retail_sales 
GROUP BY 1 
ORDER BY 2 DESC 
LIMIT 1;

-- Q.12: Which single month across all years had the peak performance?
SELECT 
    YEAR(sale_date) AS year, 
    MONTH(sale_date) AS month, 
    SUM(total_sale) AS revenue 
FROM retail_sales 
GROUP BY 1, 2 
ORDER BY 3 DESC 
LIMIT 1;

-- Q.13: Is there a dominant gender-category pattern for revenue?
SELECT 
    gender, 
    category, 
    SUM(total_sale) AS revenue 
FROM retail_sales 
GROUP BY 1, 2 
ORDER BY 3 DESC;

-- Q.14: Who are the high-repeat, high-value customers?
SELECT 
    customer_id, 
    COUNT(*) AS total_visits, 
    SUM(total_sale) AS revenue 
FROM retail_sales 
GROUP BY 1 
HAVING COUNT(*) > 1 
ORDER BY 3 DESC;

-- Q.15: Does the morning shift outperform the evening shift in total revenue?
WITH hourly_sales AS (
    SELECT *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT 
    shift, 
    SUM(total_sale) AS revenue 
FROM hourly_sales 
GROUP BY 1 
ORDER BY 2 DESC;