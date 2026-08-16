USE olist_project;

-- =========================================
-- SECTION 1: Basic SELECT Queries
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
-- SECTION 3: Aggregate Functions
-- =========================================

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
-- SECTION 3: Aggregate Functions
-- =========================================

-- Q7. Total customers
SELECT COUNT(*) AS Total_Customers
FROM olist_customers_dataset;

-- Q8. List all customer states
SELECT DISTINCT customer_state
FROM olist_customers_dataset;

-- Q9. Count unique states
SELECT COUNT(DISTINCT customer_state) AS Total_States
FROM olist_customers_dataset;

SELECT customer_city,
COUNT(*) AS Total_Customers
FROM olist_customers_dataset
GROUP BY customer_city;

USE olist_project;

-- =========================================
-- SECTION 4: GROUP BY Queries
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
-- SECTION 5: ORDER ANALYSIS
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
-- SECTION 6: PAYMENT ANALYSIS
-- =========================================

-- Q20. Total number of payment records
SELECT COUNT(*) AS Total_Payments
FROM olist_order_payments_dataset;

-- Q21. Payment methods used
SELECT DISTINCT payment_type
FROM olist_order_payments_dataset;

-- Q22. Number of orders by payment type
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
-- SECTION 7: PRODUCT ANALYSIS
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
-- SECTION 7: PRODUCT ANALYSIS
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
-- SECTION 8: SELLER ANALYSIS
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
-- SECTION 9: REVIEW ANALYSIS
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

-- Q38. Number of reviews for each score, highest first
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
-- SECTION 10: JOIN ANALYSIS
-- =========================================

-- Q40. Orders with customer location
SELECT
    o.order_id,
    o.customer_id,
    c.customer_city,
    c.customer_state,
    o.order_status
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
LIMIT 20;


-- Q41. Orders with payment information
SELECT
    o.order_id,
    o.order_status,
    p.payment_type,
    p.payment_value
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
LIMIT 20;


-- Q42. Orders with customer location and payment value
SELECT
    o.order_id,
    c.customer_city,
    c.customer_state,
    p.payment_type,
    p.payment_value
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
LIMIT 20;


-- Q43. Total payment value by customer state
SELECT
    c.customer_state,
    SUM(p.payment_value) AS Total_Sales
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY Total_Sales DESC;


-- Q44. Number of orders by customer state
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS Total_Orders
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY Total_Orders DESC;

SELECT COUNT(*)
FROM olist_order_reviews_dataset;

-- =========================================
-- Q45. Average review score by customer state
-- =========================================

SELECT
    c.customer_state,
    AVG(r.review_score) AS Average_Review_Score
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN olist_order_reviews_dataset r
    ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY Average_Review_Score DESC;