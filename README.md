# 🛒 E-commerce Orders Data Analysis

This project explores and analyzes an **E-commerce Orders dataset** from [DeepDataLake](https://deepdatalake.com/details.php?dataset_id=41).  
The analysis is performed using **PostgreSQL**, focusing on customer behavior, sales trends, product performance, and revenue insights.

---

## 📚 Dataset Overview

The dataset contains detailed information about customer orders including:

| Column Name       | Description |
|--------------------|-------------|
| `customer_id`      | Unique identifier for each customer |
| `order_date`       | Timestamp when the order was placed |
| `product_id`       | Unique product identifier |
| `category_id`      | Unique category identifier |
| `category_name`    | Category name of the product |
| `product_name`     | Name of the purchased product |
| `quantity`         | Number of items ordered |
| `price`            | Price per item (numeric) |
| `payment_method`   | Payment method used (e.g., Credit Card, PayPal, etc.) |
| `city`             | Customer’s city |
| `review_score`     | Review rating given by the customer |
| `gender`           | Gender of the customer |
| `age`              | Age of the customer |

---

## 🧱 Database Setup

Create the database and import the dataset using the following SQL:

```sql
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
```

Then import the dataset (CSV or TSV) into the `orders` table using your preferred SQL tool or command line.

---

## 🧮 SQL Queries and Insights

Below are some key analytical queries performed:

### 1. Overview
```sql
SELECT COUNT(*) FROM orders; -- Total number of orders
SELECT SUM(quantity) AS total_quantity FROM orders; -- Total items ordered
SELECT SUM(quantity * price) AS total_revenue FROM orders; -- Total revenue
SELECT AVG(review_score) AS average_review_score FROM orders; -- Average review score
```

### 2. Revenue Analysis
```sql
-- Revenue by category
SELECT category_name, SUM(quantity * price) AS revenue
FROM orders
GROUP BY category_name
ORDER BY revenue DESC;

-- Revenue by product
SELECT product_name, SUM(quantity * price) AS product_revenue
FROM orders
GROUP BY product_name
ORDER BY product_revenue DESC;

-- Monthly revenue trends
SELECT DATE_TRUNC('month', order_date) AS month,
       SUM(quantity * price) AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month;
```

### 3. Customer Insights
```sql
-- Total spend per customer (Customer Lifetime Value)
SELECT customer_id,
       SUM(quantity * price) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

-- Female repeat customers above 40
SELECT *
FROM orders
WHERE gender = 'F' AND age > 40 AND quantity > 2;
```

### 4. Product & Category Rankings
```sql
-- Ranking products by revenue within each category
SELECT product_name, category_name,
       SUM(quantity * price) AS revenue,
       RANK() OVER (PARTITION BY category_name ORDER BY SUM(quantity * price) DESC) AS rank_in_category
FROM orders
GROUP BY product_name, category_name;
```

### 5. Age Group Analysis
```sql
-- Average order value by age group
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
```

---

## 📊 Key Findings (To Fill In)

Once queries are executed, you can summarize your insights here.  
For example:
- **Top-performing category:** Electronics  
- **Most profitable product:** Smartphone X  
- **City with highest revenue:** New York  
- **Average customer review:** 4.3  
- **Highest revenue month:** November  

---

## 🧠 Tools & Technologies
- **SQL / PostgreSQL** – Data storage and querying  
- **DeepDataLake Dataset** – Source of e-commerce data  
- **Data Visualization Tools (optional)** – Tableau, Power BI, or Python for deeper insights  

---

## 🚀 Future Improvements
- Add **data visualization dashboards**  
- Perform **predictive analysis** (e.g., customer churn or product forecasting)  
- Integrate with **Python notebooks** for automation  

---

## 🤝 Contributing
Contributions are welcome!  
1. Fork the repository  
2. Create a new branch (`feature/new-analysis`)  
3. Commit your changes  
4. Open a Pull Request  

---

## 🪪 License
This project is open-source and available under the [MIT License](LICENSE).

---

## 👩‍💻 Author
**Vanessa A**  
📧 [https://de.linkedin.com/in/vanessa-adeoye]  
📊 Passionate about data engineering