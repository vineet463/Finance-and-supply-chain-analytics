# Bike Rental Shop - MySQL

### Project Overview

This project analyzes a bike rental database using SQL to understand bike inventory, customer memberships,
pricing strategies, and rental revenue trends. The goal is to extract business insights that can help 
improve operational and pricing decisions.

### Business Problem

Emily owns a bike rental shop and wants to use data to better understand her business performance.
She hired an SQL specialist to analyze the rental database and answer key business questions

#### Business Questions & SQL Analysis

1- How many bikes does the shop own by category?

 Query-
 ```
 SELECT category, COUNT(*) AS number_of_bikes,
 FROM bike
 GROUP BY category
 HAVING COUNT(*) > 2;
```
 This query identifies the bike inventory distribution across categories.

<img width="312" height="150" alt="Screenshot 2026-03-11 213455" src="https://github.com/user-attachments/assets/ecde7cfd-d7e9-4815-9e1b-fca4eb1ccf7f" />

2- Customer names with total memberships purchased

Query-
```
SELECT c.name, COUNT(m.id) AS membership_count
 FROM membership m
 RIGHT JOIN customer c ON c.id = m.customer_id
 GROUP BY c.name
 ORDER BY COUNT(1) DESC;
```
 This helps identify customers who frequently purchase memberships.

<img width="257" height="253" alt="Screenshot 2026-03-11 213503" src="https://github.com/user-attachments/assets/b2a2fb30-6451-40e1-a240-3155cd4250e4" />

3- Calculate new hourly and daily prices after category-based discounts
   Discount rules applied:
  - Electric → 10% hourly, 20% daily
   -Mountain Bike → 20% hourly, 50% daily
   -Others → 50% discount

This analysis helps evaluate pricing adjustments based on bike categories.
Query-
```
SELECT id, category, price_per_hour AS old_price_per_hour,
  CASE
  WHEN category = 'Electric' THEN ROUND(price_per_hour-(price_per_hour*0.1),2)
  WHEN category = 'Mountain bike' THEN ROUND(price_per_hour-(price_per_hour*0.2),2)
  ELSE ROUND(price_per_hour-(price_per_hour*0.5),2)
  END AS new_price_per_hour,
  price_per_day AS old_price_per_day,
  CASE
  WHEN category = 'Electric' THEN ROUND(price_per_day-(price_per_day*0.2),2)
  WHEN category = 'Mountain bike' THEN ROUND(price_per_day-(price_per_day*0.5),2)
  ELSE ROUND(price_per_day-(price_per_day*0.5),2)
  END AS new_price_per_day
  FROM bike;
```
<img width="402" height="137" alt="Screenshot 2026-03-11 213511" src="https://github.com/user-attachments/assets/6c15b37a-8a4c-4a00-9856-7713dcdaa33b" />



  4-Count of rented and available bikes by category

Query-
```
SELECT category,
COUNT(CASE WHEN status = 'Available' THEN 1 END) AS available_bike_count,
COUNT(CASE WHEN status = 'rented' THEN 1 END) AS rented_bike_count
FROM bike
GROUP BY category;
```
This query analyzes inventory utilization.

<img width="356" height="107" alt="Screenshot 2026-03-11 213517" src="https://github.com/user-attachments/assets/976af2b0-f161-46d9-980c-9fa12c8061c2" />

5-Total rental revenue by month and year

Query-
```
SELECT EXTRACT(YEAR FROM start_timestamp) AS yrs,
EXTRACT(MONTH FROM start_timestamp) AS mnth,
SUM(total_paid) AS revenue
FROM rental
GROUP BY yrs, mnth
WITH ROLLUP;
```
This query helps analyze monthly and yearly revenue trends.

<img width="191" height="267" alt="Screenshot 2026-03-11 213521" src="https://github.com/user-attachments/assets/e3534d08-17d8-4e11-b5fd-4ad14ea4f835" />

6- Revenue generated from memberships

Query-
```
SELECT
EXTRACT(YEAR FROM start_date) AS year,
EXTRACT(MONTH FROM start_date) AS month,
mt.name AS membership_type_name,
SUM(total_paid) AS total_revenue
FROM membership m
JOIN membership_type mt ON m.membership_type_id = mt.id
GROUP BY year, month, mt.name
ORDER BY year, month, mt.name;
```
This query analyzes membership revenue performance.

<img width="305" height="225" alt="Screenshot 2026-03-11 213528" src="https://github.com/user-attachments/assets/0315c362-cc44-414c-bce3-e31e0ed3b62b" />

