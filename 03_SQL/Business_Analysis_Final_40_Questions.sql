USE olist_project;

-- ============================================================
-- E-COMMERCE BUSINESS PERFORMANCE ANALYSIS
-- SQL BUSINESS ANALYSIS QUERIES
-- Beginner-to-Intermediate Portfolio Version
-- 40 practical business questions
-- ============================================================


-- =========================================
-- SECTION 1: BASIC SELECT QUERIES
-- =========================================

-- Q1. Show customer cities
SELECT customer_city
FROM olist_customers_dataset;

-- Q2. Show customer city and state
SELECT customer_city, customer_state
FROM olist_customers_dataset;

-- Q3. Show customer IDs
SELECT customer_id
FROM olist_customers_dataset;


-- =========================================
-- SECTION 2: DISTINCT & COUNT ANALYSIS
-- =========================================

-- Q4. Show customer zip codes
SELECT customer_zip_code_prefix
FROM olist_customers_dataset;

-- Q5. Show unique customer cities
SELECT DISTINCT customer_city
FROM olist_customers_dataset;

-- Q6. Count unique customer cities
SELECT COUNT(DISTINCT customer_city) AS Total_Cities
FROM olist_customers_dataset;

-- Q7. Total customers
SELECT COUNT(*) AS Total_Customers
FROM olist_customers_dataset;

-- Q8. List all customer states
SELECT DISTINCT customer_state
FROM olist_customers_dataset;

-- Q9. Count unique states
SELECT COUNT(DISTINCT customer_state) AS Total_States
FROM olist_customers_dataset;


-- =========================================
-- SECTION 3: CUSTOMER GROUPING ANALYSIS
-- =========================================

-- Q10. Count customers in each state
SELECT customer_state,
       COUNT(*) AS Total_Customers
FROM olist_customers_dataset
GROUP BY customer_state;

-- Q11. Count customers in each state (Highest to Lowest)
SELECT customer_state,
       COUNT(*) AS Total_Customers
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY Total_Customers DESC;

-- Q12. Count customers in each city
SELECT customer_city,
       COUNT(*) AS Total_Customers
FROM olist_customers_dataset
GROUP BY customer_city;

-- Q13. Top 10 cities with the highest number of customers
SELECT customer_city,
       COUNT(*) AS Total_Customers
FROM olist_customers_dataset
GROUP BY customer_city
ORDER BY Total_Customers DESC
LIMIT 10;

-- Q14. Count customers in each state and city
SELECT customer_state,
       customer_city,
       COUNT(*) AS Total_Customers
FROM olist_customers_dataset
GROUP BY customer_state, customer_city
ORDER BY customer_state, Total_Customers DESC;


-- =========================================
-- SECTION 4: ORDER ANALYSIS
-- =========================================

-- Q15. Total number of orders
SELECT COUNT(*) AS Total_Orders
FROM olist_orders_dataset;

-- Q16. Number of orders by status
SELECT order_status,
       COUNT(*) AS Total_Orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY Total_Orders DESC;

-- Q17. Total delivered orders
SELECT COUNT(*) AS Delivered_Orders
FROM olist_orders_dataset
WHERE order_status = 'delivered';

-- Q18. Orders placed each year
SELECT YEAR(order_purchase_timestamp) AS Order_Year,
       COUNT(*) AS Total_Orders
FROM olist_orders_dataset
GROUP BY Order_Year
ORDER BY Order_Year;

-- Q19. Orders placed each month
SELECT MONTH(order_purchase_timestamp) AS Order_Month,
       COUNT(*) AS Total_Orders
FROM olist_orders_dataset
GROUP BY Order_Month
ORDER BY Order_Month;


-- =========================================
-- SECTION 5: PAYMENT ANALYSIS
-- =========================================

-- Q20. Total number of payment records
SELECT COUNT(*) AS Total_Payments
FROM olist_order_payments_dataset;

-- Q21. Payment methods used
SELECT DISTINCT payment_type
FROM olist_order_payments_dataset;

-- Q22. Number of payments by payment type
SELECT payment_type,
       COUNT(*) AS Total_Payments
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY Total_Payments DESC;

-- Q23. Total payment value by payment type
SELECT payment_type,
       SUM(payment_value) AS Total_Payment_Value
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY Total_Payment_Value DESC;

-- Q24. Average payment value by payment type
SELECT payment_type,
       AVG(payment_value) AS Average_Payment_Value
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY Average_Payment_Value DESC;


-- =========================================
-- SECTION 6: PRODUCT ANALYSIS
-- =========================================

-- Q25. Total number of products
SELECT COUNT(*) AS Total_Products
FROM olist_products_dataset;

-- Q26. Number of products by category
SELECT product_category_name,
       COUNT(*) AS Total_Products
FROM olist_products_dataset
GROUP BY product_category_name
ORDER BY Total_Products DESC;

-- Q27. Top 10 product categories
SELECT product_category_name,
       COUNT(*) AS Total_Products
FROM olist_products_dataset
GROUP BY product_category_name
ORDER BY Total_Products DESC
LIMIT 10;

-- Q28. Average product weight by category
SELECT product_category_name,
       AVG(product_weight_g) AS Average_Weight
FROM olist_products_dataset
GROUP BY product_category_name
ORDER BY Average_Weight DESC;

-- Q29. Products with the highest number of photos
SELECT product_id,
       product_category_name,
       product_photos_qty
FROM olist_products_dataset
WHERE product_photos_qty IS NOT NULL
ORDER BY product_photos_qty DESC
LIMIT 10;


-- =========================================
-- SECTION 7: SELLER ANALYSIS
-- =========================================

-- Q30. Total number of sellers
SELECT COUNT(*) AS Total_Sellers
FROM olist_sellers_dataset;

-- Q31. Number of sellers by state
SELECT seller_state,
       COUNT(*) AS Total_Sellers
FROM olist_sellers_dataset
GROUP BY seller_state
ORDER BY Total_Sellers DESC;

-- Q32. Number of sellers by city
SELECT seller_city,
       COUNT(*) AS Total_Sellers
FROM olist_sellers_dataset
GROUP BY seller_city
ORDER BY Total_Sellers DESC;

-- Q33. Top 10 seller cities
SELECT seller_city,
       COUNT(*) AS Total_Sellers
FROM olist_sellers_dataset
GROUP BY seller_city
ORDER BY Total_Sellers DESC
LIMIT 10;

-- Q34. Number of unique seller states
SELECT COUNT(DISTINCT seller_state) AS Total_Seller_States
FROM olist_sellers_dataset;


-- =========================================
-- SECTION 8: REVIEW ANALYSIS
-- =========================================

-- Q35. Total number of reviews
SELECT COUNT(*) AS Total_Reviews
FROM olist_order_reviews_dataset;

-- Q36. Average review score
SELECT AVG(review_score) AS Average_Review_Score
FROM olist_order_reviews_dataset;

-- Q37. Number of reviews by score
SELECT review_score,
       COUNT(*) AS Total_Reviews
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score;

-- Q38. Number of reviews for each score (Highest to Lowest)
SELECT review_score,
       COUNT(*) AS Total_Reviews
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY Total_Reviews DESC;

-- Q39. Review score with the highest number of reviews
SELECT review_score,
       COUNT(*) AS Total_Reviews
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY Total_Reviews DESC
LIMIT 1;


-- =========================================
-- SECTION 9: JOIN ANALYSIS
-- =========================================

-- Q40. Average review score by customer state
SELECT c.customer_state,
       AVG(r.review_score) AS Average_Review_Score
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN olist_order_reviews_dataset r
    ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY Average_Review_Score DESC;
