CREATE TABLE orders (
  customer_id TEXT,
  order_date TIMESTAMP,
  product_id TEXT,
  category_id TEXT,
  category_name TEXT,
  product_name TEXT,
  quantity INTEGER,
  price NUMERIC(10, 2),
  payment_method TEXT,
  city TEXT,
  review_score INTEGER,
  gender TEXT,
  age INTEGER
);

-- quick table view while limiting to reduce resource consumption
select * from orders
limit 20;

-- total number of orders
select COUNT(*) from orders o;

-- total number of items ordered
select SUM(quantity) as total_quantity from orders o;

-- total revenue accrued from all orders
select SUM(quantity*price) as total_revenue from orders o;

-- avaerage order review score
select AVG(review_score) as average_review_score from orders o;

total revenue by category
select category_name, SUM(quantity*price) as revenue from orders o 
group by category_name 
order by revenue desc;

-- total revenue by product name
select product_name, SUM(quantity*price) as product_revenue from orders o
group by product_name 
order by product_revenue desc;

-- total number of quantities ordered by product name
select product_name, SUM(quantity) as product_quantity from orders o
group by product_name 
order by product_quantity desc;

-- total number of orders by city
select city, count(*) as num_of_city_orders from orders o 
group by city 
order by num_of_city_orders desc;

-- total revenue by city
select city, SUM(quantity*price) as total_city_revenue from orders o 
group by city 
order by total_city_revenue desc;

-- total number of orders paid for by credit card
select count(*) as cc_order_count from orders o 
where o.payment_method = 'Credit Card';

--finding the products with the best review scores in desc order
select product_name, AVG(review_score) as average_review from orders o 
group by product_name 
order by average_review desc;

-- orders by repeat customers who are female and above 40
select * from orders o 
where o.gender  = 'F' AND age > 40 AND o.quantity > 2;

--total revenue by month
SELECT DATE_TRUNC('month', order_date) AS month,
       SUM(quantity * price) AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month;

-- ranking products by revenue within each category
SELECT product_name, category_name,
       SUM(quantity * price) AS revenue,
       RANK() OVER (PARTITION BY category_name ORDER BY SUM(quantity * price) DESC) AS rank_in_category
FROM orders
GROUP BY product_name, category_name;

-- total spend by customer (Customer Lifetime Value)
SELECT customer_id,
       SUM(quantity * price) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

-- average order value by age groups
SELECT 
  CASE 
    WHEN age < 25 THEN 'Under 25'
    WHEN age BETWEEN 25 AND 40 THEN '25-40'
    WHEN age BETWEEN 41 AND 60 THEN '41-60'
    ELSE '60+' 
  END AS age_group,
  AVG(quantity * price) AS avg_order_value
FROM orders
GROUP BY age_group;