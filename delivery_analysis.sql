-- Order status
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Late %
SELECT
  COUNT(*) AS delivered_orders,
  SUM(date(order_delivered_customer_date) >
      date(order_estimated_delivery_date)) AS late_orders,
  ROUND(100.0 * SUM(date(order_delivered_customer_date) >
      date(order_estimated_delivery_date)) / COUNT(*), 2) AS late_percent
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date <> '';

-- State wise
SELECT
  c.customer_state,
  COUNT(*) AS delivered_orders,
  SUM(date(o.order_delivered_customer_date) >
      date(o.order_estimated_delivery_date)) AS late_orders,
  ROUND(100.0 * SUM(date(o.order_delivered_customer_date) >
      date(o.order_estimated_delivery_date)) / COUNT(*), 2) AS late_percent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date <> ''
GROUP BY c.customer_state
HAVING COUNT(*) >= 100
ORDER BY late_percent DESC;

-- Rating impact
SELECT
  CASE
    WHEN date(o.order_delivered_customer_date) >
         date(o.order_estimated_delivery_date) THEN 'Late'
    ELSE 'On Time'
  END AS delivery_status,
  COUNT(*) AS total_reviews,
  ROUND(AVG(r.review_score), 2) AS avg_rating
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date <> ''
GROUP BY delivery_status;
