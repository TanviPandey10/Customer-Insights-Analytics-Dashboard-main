
/*
==============================================================
Retail Customer Behavior Analysis - SQL Queries
Author: Tanmay Shukla

Description:
This SQL script contains business analysis queries used to
analyze customer purchasing behavior, revenue trends,
customer loyalty, and product category performance.

Dataset: shopping_trends.csv (imported as table: customers)

Note:
If your database keeps spaces in column names, use quotes
like "Purchase Amount (USD)".
==============================================================
*/

--------------------------------------------------------------
-- 1. Total Revenue Generated
--------------------------------------------------------------
SELECT SUM("Purchase Amount (USD)") AS total_revenue
FROM customers;

--------------------------------------------------------------
-- 2. Total Number of Customers
--------------------------------------------------------------
SELECT COUNT(DISTINCT "Customer ID") AS total_customers
FROM customers;

--------------------------------------------------------------
-- 3. Average Purchase Amount
--------------------------------------------------------------
SELECT AVG("Purchase Amount (USD)") AS avg_purchase
FROM customers;

--------------------------------------------------------------
-- 4. Revenue by Product Category
--------------------------------------------------------------
SELECT Category,
       SUM("Purchase Amount (USD)") AS total_revenue
FROM customers
GROUP BY Category
ORDER BY total_revenue DESC;

--------------------------------------------------------------
-- 5. Revenue by Gender
--------------------------------------------------------------
SELECT Gender,
       SUM("Purchase Amount (USD)") AS total_revenue
FROM customers
GROUP BY Gender;

--------------------------------------------------------------
-- 6. Average Spending by Gender
--------------------------------------------------------------
SELECT Gender,
       AVG("Purchase Amount (USD)") AS avg_spending
FROM customers
GROUP BY Gender;

--------------------------------------------------------------
-- 7. Top 10 Highest Spending Customers
--------------------------------------------------------------
SELECT "Customer ID",
       SUM("Purchase Amount (USD)") AS total_spent
FROM customers
GROUP BY "Customer ID"
ORDER BY total_spent DESC
LIMIT 10;

--------------------------------------------------------------
-- 8. Most Popular Product Category (by purchase count)
--------------------------------------------------------------
SELECT Category,
       COUNT(*) AS total_purchases
FROM customers
GROUP BY Category
ORDER BY total_purchases DESC;

--------------------------------------------------------------
-- 9. Payment Method Usage Distribution
--------------------------------------------------------------
SELECT "Payment Method",
       COUNT(*) AS usage_count
FROM customers
GROUP BY "Payment Method"
ORDER BY usage_count DESC;

--------------------------------------------------------------
-- 10. Seasonal Sales Trend
--------------------------------------------------------------
SELECT Season,
       SUM("Purchase Amount (USD)") AS seasonal_revenue
FROM customers
GROUP BY Season
ORDER BY seasonal_revenue DESC;

--------------------------------------------------------------
-- 11. Average Review Rating by Category
--------------------------------------------------------------
SELECT Category,
       AVG("Review Rating") AS avg_rating
FROM customers
GROUP BY Category
ORDER BY avg_rating DESC;

--------------------------------------------------------------
-- 12. Customers with Frequent Purchases
--------------------------------------------------------------
SELECT "Customer ID",
       "Previous Purchases"
FROM customers
ORDER BY "Previous Purchases" DESC
LIMIT 10;

--------------------------------------------------------------
-- 13. Discount Usage Analysis
--------------------------------------------------------------
SELECT "Discount Applied",
       COUNT(*) AS total_orders
FROM customers
GROUP BY "Discount Applied";

--------------------------------------------------------------
-- 14. Promo Code Usage
--------------------------------------------------------------
SELECT "Promo Code Used",
       COUNT(*) AS total_orders
FROM customers
GROUP BY "Promo Code Used";

--------------------------------------------------------------
-- 15. Average Purchase by Season
--------------------------------------------------------------
SELECT Season,
       AVG("Purchase Amount (USD)") AS avg_purchase
FROM customers
GROUP BY Season;

--------------------------------------------------------------
-- 16. Revenue Contribution by Category (Percentage)
--------------------------------------------------------------
SELECT Category,
       ROUND(SUM("Purchase Amount (USD)") * 100.0 /
       (SELECT SUM("Purchase Amount (USD)") FROM customers),2)
       AS revenue_percentage
FROM customers
GROUP BY Category
ORDER BY revenue_percentage DESC;

--------------------------------------------------------------
-- 17. Most Common Shipping Types
--------------------------------------------------------------
SELECT "Shipping Type",
       COUNT(*) AS total_orders
FROM customers
GROUP BY "Shipping Type"
ORDER BY total_orders DESC;

--------------------------------------------------------------
-- 18. Color Preference Analysis
--------------------------------------------------------------
SELECT Color,
       COUNT(*) AS purchase_count
FROM customers
GROUP BY Color
ORDER BY purchase_count DESC;

--------------------------------------------------------------
-- 19. Average Purchase Amount by Location
--------------------------------------------------------------
SELECT Location,
       AVG("Purchase Amount (USD)") AS avg_spending
FROM customers
GROUP BY Location
ORDER BY avg_spending DESC;

--------------------------------------------------------------
-- 20. High Value Purchases
--------------------------------------------------------------
SELECT "Customer ID",
       Category,
       "Purchase Amount (USD)"
FROM customers
WHERE "Purchase Amount (USD)" > 80
ORDER BY "Purchase Amount (USD)" DESC;

--------------------------------------------------------------
-- END OF SQL ANALYSIS
--------------------------------------------------------------
