-- Q45. Average review score by customer state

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