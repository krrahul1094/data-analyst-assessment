SELECT DISTINCT event_type
FROM events;

-- Funnel user counts
SELECT
    event_type,
    COUNT(DISTINCT customer_id) AS users
FROM events
WHERE event_type IN ('signup', 'trial_start', 'activated', 'churned')
GROUP BY event_type
ORDER BY FIELD(
    event_type,
    'signup',
    'trial_start',
    'activated',
    'churned'
);

SELECT
    COUNT(DISTINCT CASE WHEN event_type = 'trial_start' THEN customer_id END) * 100.0
    /
    COUNT(DISTINCT CASE WHEN event_type = 'signup' THEN customer_id END)
    AS signup_to_trial_conversion
FROM events;

SELECT
    COUNT(DISTINCT CASE WHEN event_type = 'activated' THEN customer_id END) * 100.0
    /
    COUNT(DISTINCT CASE WHEN event_type = 'trial_start' THEN customer_id END)
    AS trial_to_activated_conversion
FROM events;

SELECT
    COUNT(DISTINCT CASE WHEN event_type = 'churned' THEN customer_id END) * 100.0
    /
    COUNT(DISTINCT CASE WHEN event_type = 'activated' THEN customer_id END)
    AS activated_to_churned_rate
FROM events;

-- Funnel performance by source
SELECT
    source,
    event_type,
    COUNT(DISTINCT customer_id) AS users
FROM events
WHERE event_type IN ('signup', 'trial_start', 'activated', 'churned')
GROUP BY source, event_type
ORDER BY source;



