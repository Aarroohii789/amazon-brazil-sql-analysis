/*
Amazon Brazil SQL Analysis
Author: Arohi Sharma

Portfolio note:
This file is a clean, portfolio-ready reconstruction of the SQL used to answer the 14
business questions in the submitted report. Table/column names follow a common
Amazon/Olist-style schema; adjust names to match your local dataset if needed.

Assumed core tables:
- orders(order_id, customer_id, order_purchase_timestamp, order_delivered_customer_date, order_status)
- order_items(order_id, product_id, seller_id, price, freight_value)
- customers(customer_id, customer_unique_id, customer_city, customer_state)
- sellers(seller_id, seller_city, seller_state)
- products(product_id, product_category_name)
- payments(order_id, payment_type, payment_value)
- reviews(order_id, review_score)
*/

-- Q1. Total number of orders fulfilled by each seller state
-- Business use: fulfillment center investment planning
SELECT
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders_fulfilled
FROM order_items oi
JOIN sellers s
    ON oi.seller_id = s.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_state
ORDER BY total_orders_fulfilled DESC;


-- Q2. Cumulative revenue by product category over time
-- Business use: see which categories hit revenue early vs late in the period
WITH category_daily_revenue AS (
    SELECT
        p.product_category_name,
        DATE(o.order_purchase_timestamp) AS order_date,
        SUM(oi.price + oi.freight_value) AS daily_revenue
    FROM order_items oi
    JOIN orders o
        ON oi.order_id = o.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    WHERE o.order_status = 'delivered'
      AND p.product_category_name IS NOT NULL
    GROUP BY p.product_category_name, DATE(o.order_purchase_timestamp)
)
SELECT
    product_category_name,
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (
        PARTITION BY product_category_name
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM category_daily_revenue
ORDER BY product_category_name, order_date;


-- Q3. Most used payment method and average order value by payment type
-- Business use: payment provider negotiation
SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS total_orders,
    ROUND(AVG(order_totals.order_value), 2) AS avg_order_value
FROM payments p
JOIN (
    SELECT
        order_id,
        SUM(payment_value) AS order_value
    FROM payments
    GROUP BY order_id
) AS order_totals
    ON p.order_id = order_totals.order_id
GROUP BY p.payment_type
ORDER BY total_orders DESC, avg_order_value DESC;


-- Q4. Highest-spending customer across all orders
-- Business use: premium loyalty onboarding
SELECT
    c.customer_unique_id,
    ROUND(SUM(p.payment_value), 2) AS total_spent,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 1;


-- Q5. Average review score for each product category
-- Business use: prioritize CX intervention by category
SELECT
    pr.product_category_name,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    COUNT(DISTINCT r.order_id) AS reviewed_orders
FROM reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products pr
    ON oi.product_id = pr.product_id
WHERE pr.product_category_name IS NOT NULL
GROUP BY pr.product_category_name
ORDER BY avg_review_score ASC, reviewed_orders DESC;


-- Q6. Orders per customer, broken down by customer state
-- Business use: state-level marketing campaigns
SELECT
    c.customer_state,
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state, c.customer_unique_id
ORDER BY c.customer_state, total_orders DESC;


-- Q7. Sellers registered but never fulfilled a single order
-- Business use: dormant seller re-engagement
SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state
FROM sellers s
LEFT JOIN order_items oi
    ON s.seller_id = oi.seller_id
WHERE oi.order_id IS NULL
ORDER BY s.seller_state, s.seller_city, s.seller_id;


-- Q8. Top 5 product categories by total revenue
-- Business use: merchandising and promo budget allocation
SELECT
    pr.product_category_name,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_revenue
FROM order_items oi
JOIN products pr
    ON oi.product_id = pr.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND pr.product_category_name IS NOT NULL
GROUP BY pr.product_category_name
ORDER BY total_revenue DESC
LIMIT 5;


-- Q9. Median delivery time (days) between order placement and actual delivery
-- Business use: robust logistics performance metric (less sensitive to outliers)
WITH delivery_times AS (
    SELECT
        DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) AS delivery_days,
        ROW_NUMBER() OVER (ORDER BY DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)) AS rn,
        COUNT(*) OVER () AS total_rows
    FROM orders
    WHERE order_delivered_customer_date IS NOT NULL
      AND order_purchase_timestamp IS NOT NULL
      AND order_status = 'delivered'
)
SELECT
    ROUND(AVG(delivery_days), 2) AS median_delivery_days
FROM delivery_times
WHERE rn IN (FLOOR((total_rows + 1) / 2), CEIL((total_rows + 1) / 2));


-- Q10. Products that have never been ordered
-- Business use: dead listing cleanup
SELECT
    pr.product_id,
    pr.product_category_name
FROM products pr
LEFT JOIN order_items oi
    ON pr.product_id = oi.product_id
WHERE oi.order_id IS NULL
ORDER BY pr.product_category_name, pr.product_id;


-- Q11. Sellers who fulfilled more orders than the average seller
-- Business use: "Top Seller" badge eligibility
WITH seller_orders AS (
    SELECT
        s.seller_id,
        s.seller_state,
        COUNT(DISTINCT oi.order_id) AS fulfilled_orders
    FROM sellers s
    JOIN order_items oi
        ON s.seller_id = oi.seller_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_id, s.seller_state
),
avg_seller AS (
    SELECT AVG(fulfilled_orders) AS avg_fulfilled_orders
    FROM seller_orders
)
SELECT
    so.seller_id,
    so.seller_state,
    so.fulfilled_orders,
    ROUND(a.avg_fulfilled_orders, 2) AS platform_avg_orders
FROM seller_orders so
CROSS JOIN avg_seller a
WHERE so.fulfilled_orders > a.avg_fulfilled_orders
ORDER BY so.fulfilled_orders DESC;


-- Q12. Brazilian states with highest average review score for delivered orders
-- Business use: correlate delivery destination with satisfaction
SELECT
    c.customer_state,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    COUNT(DISTINCT o.order_id) AS delivered_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY avg_review_score DESC, delivered_orders DESC;


-- Q13. Customers who placed orders but never left a review
-- Business use: review reminder targeting
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN reviews r
    ON o.order_id = r.order_id
WHERE r.order_id IS NULL
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC, c.customer_unique_id;


-- Q14. Month with the highest number of orders placed
-- Business use: demand forecasting / staffing
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY total_orders DESC
LIMIT 1;
