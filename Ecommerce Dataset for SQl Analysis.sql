SELECT * FROM ecommerce.ecommerce_dataset_10000;

#Basic Analysis

# Total Revenue
SELECT SUM(quantity * unit_price) AS total_Reveune
FROM ecommerce_dataset_10000
WHERE order_status = "Delivered";

# Revenue by category
SELECT category,
		SUM(quantity * unit_price) AS category_sales
FROM ecommerce_dataset_10000
WHERE order_status = "Delivered"
GROUP BY category
ORDER BY category_sales;

# Top 5 Customers by spend
SELECT customer_id, first_name, last_name, 
		SUM(quantity *unit_price) As total_spend
FROM ecommerce_dataset_10000
WHERE order_status = "delivered"
GROUP BY customer_id, first_name, last_name
ORDER BY total_spend
LIMIT 5;

# payment method popularity
SELECT payment_method, count(order_id) AS order_count
FROM ecommerce_dataset_10000
GROUP BY payment_method
ORDER BY order_count DESC;

# Rating Distribution
SELECT rating, count(review_id) as review_count
FROM ecommerce_dataset_10000
GROUP BY rating
ORDER BY review_count DESC;


# Use Case & SQL/Analysis

# Customer demographics analysis (Gender, age group, countries)
## Count of customers by gender
SELECT gender, COUNT(distinct customer_id) as Customer_count
FROM ecommerce_dataset_10000
GROUP BY gender;
## Customers by age group and country
SELECT Country, age_group, count(Distinct customer_id) as Customer_count
FROM ecommerce_dataset_10000
GROUP BY Country, age_group
ORDER BY customer_count DESC;

# Sales trends by product, category and time period
## Monthly Sales revenue trend
SELECT DATE_FORMAT(order_date, "%Y-%m") AS Month,
       SUM(quantity * unit_price) AS Month_sales
FROM ecommerce_dataset_10000
WHERE order_status = "Delivered"
GROUP BY DATE_FORMAT(order_date, "%Y-%m")
ORDER BY Month;

# Customer segmentation (high spenders, frequent buyers, churn risk)
## Total Spend per customer
SELECT customer_id,
		SUM(quantity * unit_price) as total_spend,
        COUNT(DISTINCT order_id) as Order_count
FROM ecommerce_dataset_10000
WHERE order_status = "Delivered"
GROUP BY customer_id
ORDER BY total_spend DESC;

## churn risk: customers with no purchases in last 6 months
SELECT customer_id
FROM ecommerce_dataset_10000
GROUP BY customer_id
HAVING MAX(order_date) < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

# Product performance analysis (top-selling, low-rated, high-rated)
## Top-selling products
SELECT product_id, product_name,
		SUM(quantity) AS total_unit,
        SUM(quantity * unit_price) AS revenue
FROM ecommerce_dataset_10000
WHERE order_status = "Delivered"
GROUP BY product_id, product_name
ORDER BY total_unit DESC
LIMIT 5;

# Average rating per product
SELECT product_id, product_name,
		AVG(rating) AS AVG_rating,
        COUNT(review_id) AS review_count
FROM ecommerce_dataset_10000
GROUP BY product_id, product_name
ORDER BY AVG_rating DESC;

# Order and payment method insights
## Order status distribution
SELECT order_status, COUNT(order_id) AS order_count
FROM ecommerce_dataset_10000
GROUP BY Order_status;

# Review sentiment and rating distribution
SELECT CASE 
         WHEN rating >= 4 THEN 'Positive'
         WHEN rating = 3 THEN 'Neutral'
         ELSE 'Negative'
       END AS sentiment,
       COUNT(*) AS review_count
FROM ecommerce_dataset_10000
GROUP BY sentiment;































