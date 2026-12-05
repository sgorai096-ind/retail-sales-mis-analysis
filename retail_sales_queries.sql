-- ============================================================
-- Regional Retail Sales & Delivery Performance Analysis
-- Tools: MySQL (Schema, Joins, Aggregations, CASE WHEN)
-- ============================================================

CREATE DATABASE IF NOT EXISTS retail_mis_project;
USE retail_mis_project;

-- 1. Create Relational Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    region VARCHAR(20),
    segment VARCHAR(20)
);

CREATE TABLE my_orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    category VARCHAR(30),
    sales_amount DECIMAL(10,2),
    delivery_days INT,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2. Insert Sample Dataset
INSERT INTO customers VALUES
(101, 'Arijit Sen', 'Kolkata', 'East', 'Corporate'),
(102, 'Moumita Das', 'Durgapur', 'East', 'Retail'),
(103, 'Rohan Verma', 'Mumbai', 'West', 'Corporate'),
(104, 'Sneha Patil', 'Pune', 'West', 'Retail'),
(105, 'Karthik Nair', 'Bengaluru', 'South', 'Corporate'),
(106, 'Ananya Roy', 'Bishnupur', 'East', 'Retail'),
(107, 'Vikram Sharma', 'Delhi', 'North', 'Wholesale'),
(108, 'Priya Menon', 'Chennai', 'South', 'Retail'),
(109, 'Sourav Mondal', 'Asansol', 'East', 'Wholesale'),
(110, 'Neha Gupta', 'Jaipur', 'North', 'Retail');

INSERT INTO my_orders VALUES
(5001, 101, '2026-10-02', 'Electronics', 18500.00, 3, 'Delivered'),
(5002, 102, '2026-10-04', 'Office Supplies', 2400.00, 6, 'Delivered'),
(5003, 103, '2026-10-05', 'Furniture', 32000.00, 4, 'Delivered'),
(5004, 104, '2026-10-07', 'Electronics', 9500.00, 7, 'Returned'),
(5005, 105, '2026-10-10', 'Electronics', 45000.00, 2, 'Delivered'),
(5006, 106, '2026-10-12', 'Office Supplies', 1800.00, 5, 'Delivered'),
(5007, 107, '2026-10-15', 'Furniture', 28000.00, 8, 'Delivered'),
(5008, 108, '2026-10-18', 'Electronics', 12000.00, 3, 'Cancelled'),
(5009, 109, '2026-10-20', 'Office Supplies', 15500.00, 6, 'Delivered'),
(5010, 110, '2026-10-22', 'Furniture', 14000.00, 4, 'Delivered'),
(5011, 101, '2026-11-01', 'Furniture', 22000.00, 3, 'Delivered'),
(5012, 103, '2026-11-04', 'Electronics', 39000.00, 2, 'Delivered'),
(5013, 105, '2026-11-08', 'Office Supplies', 8500.00, 3, 'Delivered'),
(5014, 107, '2026-11-12', 'Electronics', 19500.00, 9, 'Returned'),
(5015, 102, '2026-11-15', 'Electronics', 11200.00, 5, 'Delivered');

-- 3. Region & Customer Segment Revenue Analysis
SELECT 
    c.region,
    c.segment,
    COUNT(o.order_id) AS total_delivered_orders,
    SUM(o.sales_amount) AS total_revenue,
    ROUND(AVG(o.sales_amount), 2) AS avg_order_value
FROM my_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.region, c.segment
ORDER BY total_revenue DESC;

-- 4. Order Value Tier Segmentation (CASE WHEN)
SELECT 
    CASE 
        WHEN o.sales_amount >= 25000 THEN 'High Value'
        WHEN o.sales_amount >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_tier,
    COUNT(o.order_id) AS order_count,
    SUM(o.sales_amount) AS tier_revenue
FROM my_orders o
WHERE o.order_status = 'Delivered'
GROUP BY order_tier
ORDER BY tier_revenue DESC;

-- 5. Delivery SLA Compliance Check (Target <= 4 Days)
SELECT 
    o.order_id,
    c.city,
    c.region,
    o.delivery_days,
    CASE 
        WHEN o.delivery_days <= 4 THEN 'On-Time'
        ELSE 'Delayed'
    END AS delivery_status
FROM my_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered';

-- 6. Master Export Query for Excel MIS Summary
SELECT 
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    c.city,
    c.region,
    c.segment,
    o.category,
    o.sales_amount,
    o.delivery_days,
    o.order_status,
    CASE 
        WHEN o.sales_amount >= 25000 THEN 'High Value'
        WHEN o.sales_amount >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_tier,
    CASE 
        WHEN o.order_status <> 'Delivered' THEN 'Not Delivered'
        WHEN o.delivery_days <= 4 THEN 'On-Time'
        ELSE 'Delayed'
    END AS delivery_status
FROM my_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date;
