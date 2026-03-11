- Question 1: How many bikes does the shop own by category?

SELECT category, COUNT(*) AS number_of_bikes,
FROM bike
GROUP BY category
  Having count(*) > 2;

- Question 2: Customer names with total memberships purchased

SELECT c.name, COUNT(m.id) AS membership_count
 FROM membership m
 RIGHT JOIN customer c ON c.id = m.customer_id
 GROUP BY c.name
 ORDER BY COUNT(1) DESC;


- Question 3: Calculate new hourly and daily prices after category-based discounts Discount rules applied:

Electric → 10% hourly, 20% daily 
  -Mountain Bike → 20% hourly,50% daily 
  -Others → 50% discount
  
  Query-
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

- Question 4: Count of available vs rented bikes by category

SELECT category,
COUNT(CASE WHEN status = 'Available' THEN 1 END) AS available_bike_count,
COUNT(CASE WHEN status = 'rented' THEN 1 END) AS rented_bike_count
FROM bike
GROUP BY category;


- Question 5: Total rental revenue by month and year

SELECT EXTRACT(YEAR FROM start_timestamp) AS yrs,
EXTRACT(MONTH FROM start_timestamp) AS mnth,
SUM(total_paid) AS revenue
FROM rental
GROUP BY yrs, mnth
WITH ROLLUP;


- Question 6: Revenue generated from memberships

Query-

SELECT
EXTRACT(YEAR FROM start_date) AS year,
EXTRACT(MONTH FROM start_date) AS month,
mt.name AS membership_type_name,
SUM(total_paid) AS total_revenue
FROM membership m
JOIN membership_type mt ON m.membership_type_id = mt.id
GROUP BY year, month, mt.name
ORDER BY year, month, mt.name;
