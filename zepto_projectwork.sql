drop table if exists zepto;

create table zepto(
SKU_ID SERIAL PRIMARY KEY , 
Category VARCHAR(120) , 
Name VARCHAR(150) NOT NULL , 
MRP NUMERIC(8,2) , 
Discount_Percent NUMERIC(5,2) , 
Available_Quantity INTEGER , 
Discounted_SellingPrice NUMERIC(8,2) , 
Weight_InGrams INTEGER , 
OutOfStock BOOLEAN , 
Quantity INTEGER
);

--data exploration 

--count of data 
SELECT COUNT(*) FROM zepto;

--sample data 
SELECT * FROM zepto;
LIMIT 10;

--null values
SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discount_percent IS NULL
OR
discounted_sellingprice IS NULL
OR
weight_ingrams IS NULL
OR
available_quantity IS NULL
OR
outofstock IS NULL
OR
quantity IS NULL;

--different product categories
SELECT DISTINCT category 
FROM zepto
ORDER BY category;

--products in stock vs out of stock 
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

--product names present multiple times
SELECT name, COUNT(sku_id) as "Number of SKUs"
FROM zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) DESC;

--data cleaning 

-- products with price = 0 
SELECT * FROM zepto 
WHERE mrp = 0 OR discounted_SellingPrice = 0;

DELETE FROM zepto
WHERE mrp = 0;

--convert paise to rupees
UPDATE zepto 
SET mrp = mrp/100.0,
discounted_SellingPrice = discounted_SellingPrice/100.0;

SELECT mrp, discounted_SellingPrice FROM zepto

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discount_percent
FROM zepto
ORDER BY discount_percent DESC
LIMIT 10;

-- Q2. What are the Products with High MRP but Out Of Stock

SELECT DISTINCT name, mrp
FROM zepto 
WHERE outOfStock = TRUE and mrp > 300
ORDER BY mrp DESC;

-- Q3. Calculate Estimated Revenue for each category
SELECT category , 
SUM(discounted_SellingPrice * available_Quantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%
SELECT DISTINCT name, mrp, discount_Percent
FROM zepto 
WHERE mrp > 500 AND discount_Percent < 10
ORDER BY mrp DESC, discount_Percent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage
SELECT category ,
ROUND(AVG(discount_Percent),2) AS avg_discount
FROM zepto
GROUP BY category 
ORDER BY avg_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value
SELECT DISTINCT name, weight_InGrams, discounted_SellingPrice,
ROUND(discounted_SellingPrice/weight_InGrams,2) AS price_per_gram
FROM zepto 
WHERE weight_InGrams >= 100 
ORDER BY price_per_gram ;

-- Q7. Group the products into categories like low, medium, Bulk
SELECT DISTINCT name, weight_InGrams, 
CASE WHEN weight_InGrams < 1000 THEN 'Low'
     WHEN weight_InGrams < 5000 THEN 'Medium'
	 ELSE 'Bulk'
	 END AS weight_category
FROM zepto;	 

-- Q8. What is the Total Inventory Weight Per Category
SELECT category ,
SUM(weight_InGrams * available_quantity) AS total_weight 
FROM zepto
GROUP BY category 
ORDER BY total_weight;

 
