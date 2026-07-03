drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availabilityQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms Integer,
outOfStock BOOLEAN,
quantity INTEGER
);

--checking if rows are imported 
SELECT COUNT(*) FROM zepto;
--output
SELECT * FROM zepto;
--WANT TO SEE SOME DATA ONLY
SELECT * FROM zepto
LIMIT 7;
--NULL VALUES 
SELECT * 
FROM zepto
WHERE name IS NULL
   OR category IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR discountedSellingPrice IS NULL
   OR availabilityQuantity IS NULL
   OR weightInGms IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;
--DIFFERENT PROUDUCT CATEGORIES
SELECT DISTINCT category
FROM zepto
ORDER BY category;
---seeing in stock vs out of stock 
 SELECT outOfStock , COUNT (sku_id)
 FROM zepto
 GROUP BY outOfStock;
---product names present multiple times
SELECT name, COUNT (sku_id) as "NUMBER OF SKUs"
 FROM zepto
 GROUP BY name
 HAVING count(sku_id)>1
 ORDER BY count(sku_id) DESC;
 
---DATA CLEANING 
--PRODUCTS WITH PRICE=0
SELECT * FROM zepto
WHERE mrp=0 OR discountedSellingPrice=0;

DELETE FROM zepto where mrp=0;
--checking ruppee
Update zepto
set mrp=mrp/100.0,
discountedSellingPrice=discountedSellingPrice/100.0;

SELECT mrp,discountedSellingPrice FROM zepto;

--TOP 10 DISCOUNTED ITEMS
SELECT DISTINCT name,mrp,discountPercent
FROM zepto 
ORDER BY discountPercent DESC 
LIMIT 10;
----CHECK HIGH PRICE OUT OF STOCK PRODUCTS
SELECT DISTINCT name,mrp
FROM zepto
WHERE outOfstock= TRUE and mrp>300
ORDER BY mrp DESC;
-----revenue
SELECT category,
SUM( discountedSellingPrice * availabilityQuantity ) AS total_revenue
FROM zepto
Group by category
Order by total_revenue;
------mrp>500 and less disocunt <10%
SELECT DISTINCT name,mrp,discountPercent
FROM zepto 
WHERE mrp >500 AND discountPercent<10
ORDER BY discountPercent DESC ,mrp DESC;
-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category,
       ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name,
       weightInGms,
       discountedSellingPrice,
       ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;
-- Q7. Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name,
       weightInGms,
       CASE
           WHEN weightInGms < 1000 THEN 'Low'
           WHEN weightInGms < 5000 THEN 'Medium'
           ELSE 'Bulk'
       END AS weight_category
FROM zepto;
-- Q8. What is the Total Inventory Weight Per Category
SELECT category,
       SUM(weightInGms * availabilityQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC;


