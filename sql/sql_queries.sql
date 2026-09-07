CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;
SELECT COUNT(*) FROM cleaned_data;
-- Q1: Total revenue kitna hai?
SELECT SUM(Quantity * UnitPrice) AS total_revenue FROM cleaned_data;
-- Q2: Top 5 customers by spending
SELECT CustomerID, SUM(Quantity * UnitPrice) AS total_spent
FROM cleaned_data
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 5;
-- Q3: Monthly revenue trend
SELECT DATE_FORMAT(STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i'), '%Y-%m') AS month,
       SUM(Quantity * UnitPrice) AS revenue
FROM cleaned_data
GROUP BY month
ORDER BY month;
-- Q4: Top 10 best-selling products
SELECT Description, SUM(Quantity) AS total_sold
FROM cleaned_data
GROUP BY Description
ORDER BY total_sold DESC
LIMIT 10;
-- Q5: Country-wise revenue
SELECT Country, SUM(Quantity * UnitPrice) AS revenue
FROM cleaned_data
GROUP BY Country
ORDER BY revenue DESC;
SELECT InvoiceDate FROM cleaned_data LIMIT 3;
-- Q3: Monthly revenue trend (Fixed)
SELECT DATE_FORMAT(STR_TO_DATE(InvoiceDate, '%Y-%m-%d %H:%i:%s'), '%Y-%m') AS month,
       SUM(Quantity * UnitPrice) AS revenue
FROM cleaned_data
GROUP BY month
ORDER BY month;