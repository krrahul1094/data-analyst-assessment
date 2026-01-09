-- Monthly MRR from active subscriptions
SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS month,
    SUM(monthly_price) AS mrr
FROM subscriptions
WHERE status = 'active'
GROUP BY month
ORDER BY month;

-- ARR based on current active subscriptions
SELECT
    SUM(monthly_price) * 12 AS arr
FROM subscriptions
WHERE status = 'active';

-- Total churned customers
SELECT
    COUNT(DISTINCT customer_id) AS churned_customers
FROM subscriptions
WHERE status = 'canceled';

-- Total customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM subscriptions;

-- Customer churn rate
SELECT
    (COUNT(DISTINCT CASE WHEN status = 'canceled' THEN customer_id END) * 100.0)
    /
    COUNT(DISTINCT customer_id) AS churn_rate_percentage
FROM subscriptions;

-- Revenue churn
SELECT
    SUM(monthly_price) AS revenue_churn
FROM subscriptions
WHERE status = 'canceled';

SELECT
    (SUM(CASE WHEN status = 'canceled' THEN monthly_price ELSE 0 END) * 100.0)
    /
    SUM(monthly_price) AS revenue_churn_rate_percentage
FROM subscriptions;


-- Average Revenue per Customer
SELECT
    AVG(monthly_price) AS arpc
FROM subscriptions
WHERE status = 'active';




select * from subscriptions;


















