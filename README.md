
## Project Overview

This project analyzes SaaS growth and go-to-market performance using customer, subscription, and event-level data. The goal is to understand revenue trends, customer churn, funnel efficiency, and acquisition channel effectiveness using SQL, Python, and Power BI.

## Tools Used

**MySQL –** Data storage, cleaning, and analytical queries

**Python (pandas, mysql-connector) –** CSV loading and data validation

**Power BI –** Dashboard and visual analysis

## Data Description

### The analysis uses three datasets:

**customers.csv –** Customer profile and signup information

**subscriptions.csv –** Subscription lifecycle and monthly revenue

**events.csv –** User lifecycle events and acquisition source data

## Data Quality Issues Identified

### The raw datasets contained several real-world data issues:

Missing customer segments and signup dates

Duplicate signup events for the same customer

Canceled subscriptions with missing end dates

Incomplete funnel events (no explicit “paid” event)

## Data Cleaning & Assumptions

### The following assumptions were applied to ensure analytical consistency:

Customers with missing segment were labeled as “Unknown”

Customers without a signup_date were removed, as funnel analysis requires a signup point

Duplicate signup events for the same customer on the same day were treated as system duplicates and removed

Canceled subscriptions without an end_date were assumed to have churned on their start_date

Funnel analysis was adapted to available events: **signup → trial_start → activated → churned**

All assumptions were documented directly in SQL scripts.

## Metric Definitions

**MRR (Monthly Recurring Revenue):** Total monthly revenue from active subscriptions

**ARR (Annual Recurring Revenue):** MRR multiplied by 12

**Customer Churn:** Number of customers who canceled their subscription

**Revenue Churn:** Monthly revenue lost due to canceled subscriptions

**ARPC (Average Revenue per Customer):** Average monthly revenue per active customer

## Funnel Analysis

### The user funnel was built using available lifecycle events:

**Signup → Trial Start → Activation → Churn**


Conversion rates were calculated between each stage to identify drop-off points. Funnel performance was also analyzed by acquisition source to compare user quality across channels.

## Dashboard Overview

### The Power BI dashboard provides a high-level executive view of business performance:

**Monthly MRR Trend:** Shows how recurring revenue changes over time

**User Funnel:** Highlights drop-offs between lifecycle stages

**Customer Churn Overview:** Compares active vs churned customers

**Source Performance Matrix:** Evaluates funnel progression by acquisition channel

The dashboard focuses on clarity and insight rather than visual complexity.

Due to Power BI license limitations, live dashboard sharing was not enabled. Dashboard screenshot has been provided instead.

## 📊 Dashboard Screenshot

![Power BI Dashboard](dashboard/dashboard_screenshots.png)
