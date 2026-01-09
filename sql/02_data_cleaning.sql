SELECT COUNT(*) 
FROM customers 
WHERE segment IS NULL;

 -- customers with missing segment are labeled as 'Unknown'
UPDATE customers
SET segment = 'Unknown'
WHERE segment IS NULL;

SELECT COUNT(*) 
FROM customers 
WHERE signup_date IS NULL;

-- customers without signup_date are removed as funnel analysis requires signup
DELETE FROM customers
WHERE signup_date IS NULL;

-- check dplicate signup
SELECT customer_id, event_date, COUNT(*)
FROM events
WHERE event_type = 'signup'
GROUP BY customer_id, event_date
HAVING COUNT(*) > 1;

CREATE TEMPORARY TABLE keep_signups AS
SELECT MIN(event_id) AS event_id
FROM events
WHERE event_type = 'signup'
GROUP BY customer_id, event_date;

-- Keeping the earliest signup event and removing others
DELETE FROM events
WHERE event_type = 'signup'
AND event_id NOT IN (
    SELECT event_id FROM keep_signups
);
DROP TEMPORARY TABLE keep_signups;

-- canceled subscriptions without end_date are churned on start_date
UPDATE subscriptions
SET end_date = start_date
WHERE status = 'canceled'
AND end_date IS NULL;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM events;
SELECT COUNT(*) FROM subscriptions;




select * from customers;
SELECT * FROM events;
select * from keep_signups;















