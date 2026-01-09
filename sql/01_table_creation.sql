CREATE DATABASE IF NOT EXISTS saas_analytics;
USE saas_analytics;

-- Customers table
CREATE TABLE customers (
    customer_id VARCHAR(10),
    signup_date DATE,
    segment VARCHAR(50),
    country VARCHAR(50),
    is_enterprise BOOLEAN
);

-- Events table
CREATE TABLE events (
    event_id VARCHAR(10),
    customer_id VARCHAR(10),
    event_type VARCHAR(50),
    event_date DATE,
    source VARCHAR(50)
);

-- Subscriptions table
CREATE TABLE subscriptions (
    subscription_id VARCHAR(10),
    customer_id VARCHAR(10),
    start_date DATE,
    end_date DATE,
    monthly_price INT,
    status VARCHAR(20)
);
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM events;
SELECT COUNT(*) FROM subscriptions;

















