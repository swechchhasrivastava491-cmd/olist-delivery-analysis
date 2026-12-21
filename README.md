# olist-delivery-analysis
# Olist Delivery Performance Analysis (SQL)

## Objective
Find how often orders are late, where, and how this relates to ratings.

## Tools
SQLite (DB Browser): JOIN, GROUP BY, HAVING, CASE

## Data
Olist orders, customers and reviews (Kaggle)

## Key Findings
- 6,534 of 96,470 delivered orders (6.77%) arrived late
- AL had the highest late rate (21.41%) among states with 100+ orders
- RJ accounted for about 23% of all late orders
- Average rating was 2.27 for late orders vs 4.29 for on-time orders

## Recommendations
- Improve delivery in RJ and high late-rate states
- Alert customers early when an order is likely to be delayed

![Rating result](rating_result.png)
