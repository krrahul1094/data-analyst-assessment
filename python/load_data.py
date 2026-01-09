# Load CSV files
import pandas as pd
import mysql.connector

customers = pd.read_csv(r'../data/customers.csv')
events = pd.read_csv(r'../data/events.csv')
subscriptions = pd.read_csv(r'../data/subscriptions.csv')

# Replace NaN with None
customers = customers.where(pd.notnull(customers), None)
events = events.where(pd.notnull(events), None)
subscriptions = subscriptions.where(pd.notnull(subscriptions), None)

customers['signup_date'] = pd.to_datetime(
    customers['signup_date'],
    format='%d-%m-%Y',
    errors='coerce'
)

# Connect to MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="12345",
    database="saas_analytics"
)

cursor = conn.cursor()

# Insert customers
for _, row in customers.iterrows():
    cursor.execute(
        """
        INSERT INTO customers (customer_id, signup_date, segment, country, is_enterprise)
        VALUES (%s, %s, %s, %s, %s)
        """,
        tuple(row)
    )

# Insert events
for _, row in events.iterrows():
    cursor.execute(
        """
        INSERT INTO events (event_id, customer_id, event_type, event_date, source)
        VALUES (%s, %s, %s, %s, %s)
        """,
        tuple(row)
    )

# Insert subscriptions
for _, row in subscriptions.iterrows():
    cursor.execute(
        """
        INSERT INTO subscriptions (subscription_id, customer_id, start_date, end_date, monthly_price, status)
        VALUES (%s, %s, %s, %s, %s, %s)
        """,
        tuple(row)
    )

conn.commit()
conn.close()

print("Data loaded successfully!")
