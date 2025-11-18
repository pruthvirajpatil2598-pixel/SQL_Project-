Drop table if exists zepto;

create table zepto( sku_id SERIAL PRIMARY KEY,
					category VARCHAR(150),
					name VARCHAR(150) NOT NULL,
					mrp NUMERIC(10,2),
					discountPercent NUMERIC(5,2),
					availableQuantity INTEGER,
					discountedsellingPrice NUMERIC(10,2),
					weightingrm INTEGER,
					outofstock BOOLEAN,
					quantity INTEGER);
					
 	 
)
-- Count of Alll Rows 
SELECT COUNT(*)FROM zepto;
-- Sample Data 
SELECT* FROM zepto
LIMIT 10;

-- Null Value 
SELECT * FROM zepto 
where discountedsellingprice is NULL
OR 
mrp IS NULL
OR
discountPercent IS NULL
OR
availableQuantity IS NULL
OR
discountedsellingPrice IS NULL
OR
weightingrm IS NULL
OR
quantity IS NULL;

-- Didderent product catergories 
SELECT DISTINCT category
FROM zepto
ORDER BY category;

-- How many product in stock vs out of stock 
SELECT outofstock,COUNT(sku_id)
FROM zepto 
GROUP BY outofstock;

-- product name present multiple times 
SELECT name, count (sku_id)
FROM zepto
GROUP BY name 
HAVING COUNT (sku_id)>1
ORDER BY COUNT (sku_id)DESC;

-- DATA CLEANING 
--Product with price =0
SELECT * FROM zepto 
WHERE mrp = 0 ;

DELETE FROM zepto 
WHERE mrp =0;

-- Convert paise into Ruppes 
UPDATE zepto 
SET mrp=mrp/100.0,
discountedsellingPrice=discountedsellingPrice/100.0 ;

SELECT mrp,discountedsellingPrice FROM zepto ;

-- Find the top 10 best value product based on discount percentage 

SELECT DISTINCT name,mrp, discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;

-- what are the product with high MRP but out of stock 
SELECT DISTINCT name, mrp
FROM zepto 
where  outofstock = TRUE AND  mrp>300
ORDER BY mrp DESC ;

-- calculate estimated revenue fro each categeory 

SELECT 	category ,
sum(discountedsellingPrice*availableQuantity) AS Total_revenue 
FROM zepto
GROUP BY 	category
ORDER BY  Total_revenue ;

-- find all product where mrp is greater than 500 and  discount is less than 10% 
SELECT DISTINCT name, mrp , discountPercent
FROM zepto 
where mrp > 500 AND  discountPercent < 10
ORDER BY mrp DESC,  discountPercent DESC;

-- Identify which product categeory offers thre heighest average discount percentage 
SELECT category,
Round( AVG( discountPercent),2)AS Avg_discount 
FROM zepto 
GROUP BY  category 
ORDER BY Avg_discount  DESC 
LIMIT 5 ; 
create table zepto( sku_id SERIAL PRIMARY KEY,
					category VARCHAR(150),
					name VARCHAR(150) NOT NULL,
					mrp NUMERIC(10,2),
					discountPercent NUMERIC(5,2),
					availableQuantity INTEGER,
					discountedsellingPrice NUMERIC(10,2),
					weightingrm INTEGER,
					outofstock BOOLEAN,
					quantity INTEGER);
					



-- Find the price per grm for product above 100 grm and sort by best value 
SELECT DISTINCT name, weightingrm, discountedsellingPrice,
Round (discountedsellingPrice/weightingrm,2) AS price_per_grm
FROM zepto
WHERE weightingrm >=100 
ORDER BY price_per_grm;

-- Group the product into categeories like low medium , Bulk 
SELECT DISTINCT name , weightingrm,
CASE  WHEN weightingrm < 1000 THEN 'Low'
	 WHEN weightingrm < 5000 THEN 'Meduim'
	 ELSE 'Bulk' 
	 END AS weight_categeory
	 FROM zepto ;

-- what is the total inventory weight per categeory 
SELECT category   ,
SUM (weightingrm * 	availableQuantity ) AS total_weight 
FROM zepto
GROUP BY category 
ORDER BY total_weight ; 

