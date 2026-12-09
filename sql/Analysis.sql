create database zeptosql;
use zeptosql;

# creating table

CREATE TABLE IF NOT EXISTS zepto_raw (
    category VARCHAR(150),
    name VARCHAR(500),
    mrp DECIMAL(12,2),
    discountPercent DECIMAL(5,2),
    availableQuantity INT,
    discountedSellingPrice DECIMAL(12,2),
    weightInGms INT,
    outOfStock VARCHAR(10),
    quantity INT
);
# 1 data exploration

# verifying data export
select * from zepto_raw;

# check count of data records
select count(*) as total_records
from zepto_raw;

# verifying table structure
describe zepto_raw;

# inspect the imported records
select * from zepto_raw limit 10;

# Verify stock availablity
select outOfStock,count(*) as total_records
from zepto_raw
group by outOfStock;

# checking different categories
select distinct category
from zepto_raw
order by category;

# checking product is appearing multiple times or not
select name ,count(*) as appearance_count
from zepto_raw
group by name having count(*) > 1
order by appearance_count desc;

# checking null values
select * from zepto_raw
where name is null 
or
category is null
or 
mrp is null
or 
discountPercent is null
or
availableQuantity is null
or 
discountedSellingPrice is null
or 
weightInGms is null
or
outOfStock is null
or
quantity is null;

# category wise product count
select category,count(*) as total_listings
from zepto_raw
group by category
order by total_listings desc;

#checking numerical value ranges

select
MIN(mrp) AS min_mrp,
MAX(mrp) AS max_mrp,
MIN(discountedSellingPrice) AS min_price,
MAX(discountedSellingPrice) AS max_price,
MIN(discountPercent) AS min_discount,
MAX(discountPercent) AS max_discount,
MIN(availableQuantity) AS min_stock,
MAX(availableQuantity) AS max_stock,
MIN(weightInGms) AS min_weight,
MAX(weightInGms) AS max_weight,
MIN(quantity) AS min_quantity,
MAX(quantity) AS max_quantity
from zepto_raw;

# 2 data cleaning

# product with zero price
select * from zepto_raw
where mrp = 0 or discountedSellingPrice = 0;

delete from zepto_raw 
where mrp = 0 or discountedSellingPrice = 0;

# convert paise into ruppees

update zepto_raw
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select * from zepto_raw 
limit 5;

# sellingprice higher than mrp ?
select * from zepto_raw
where discountedSellingPrice > mrp;

# products having zero weight

select * from zepto_raw
where weightInGms = 0
order by category;

# is stock availablity consistent?

select * from zepto_raw
where (outOfStock = 'true' and availableQuantity > 0)
	or(outOfStock = 'false' and availableQuantity = 0);

# checking identical records

select *, COUNT(*) as occurrence_count
from zepto_raw
group by category, name, mrp, discountPercent,
         availableQuantity, discountedSellingPrice,
         weightInGms, outOfStock, quantity
having count(*) > 1;

# 3 Analysis

# Q1. Find the top 10 best-value products based on the discount percentage.

select distinct name,mrp,discountPercent,discountedSellingPrice
from zepto_raw
order by discountPercent desc
limit 10;

# Q2.What are the Products with High MRP but Out of Stock
select distinct name, mrp
from zepto_raw
where outOfStock = 'TRUE' and mrp >300
order by mrp desc;

# Q3.Calculate Estimated Revenue for each category

select category,sum(discountedSellingPrice * availableQuantity) as inventory_retail_value
from zepto_raw
group by category
order by inventory_retail_value desc;

# 04. Find all products where MRP is greater than ₹500 and discount is less than 10%.

select distinct name,mrp,discountPercent 
from zepto_raw
where mrp > 500 and discountPercent < 10
order by mrp desc, discountPercent desc;

# Q5. Identify the top 5 categories offering the highest average discount percentage.

select category,round(avg(discountPercent),2) as avg_discount
from zepto_raw
group by category
order by avg_discount desc
limit 5;

# Q6. Find the price per gram for products above 100g and sort by best value.

select distinct name,category, weightInGms,discountedSellingPrice,round(discountedSellingPrice/weightInGms,2) as price_per_gram
from zepto_raw
where weightInGms >= 100
order by price_per_gram;

# Q7.Group the products into categories like Low, Medium, Bulk.

select distinct name,weightInGms,
case when weightInGms <= 0 then 'Unknown'
 when weightInGms < 1000 then 'Low'
	when weightInGms < 5000 then 'Medium' 
		else 'Bulk'
        end as weight_category
from zepto_raw;

# Q8.What is the Total Inventory Weight Per Category

select category,round(sum(weightInGms * availableQuantity)/1000.0,2) as total_weight_kg
from zepto_raw
group by category
order by total_weight_kg desc;

# Q9.What percent of products are out of stock?

select outOfStock,count(*) as total_listings,
round(count(*) * 100 / (select count(*) from zepto_raw), 2) as percentage
from zepto_raw
group by outOfStock;

# Q10.Cross-Functional Category Performance & Risk Analysis
select category,
count(*) as total_listings,
sum(availableQuantity) as total_stock,
round(avg(discountPercent), 2) as avg_discount,
round(avg(discountedSellingPrice), 2) as avg_price,
round(avg(outOfStock = 'TRUE') * 100, 2) as stockout_rate,
sum(discountPercent >= 20 and outOfStock = 'TRUE') as discounted_stockouts,
round(sum(discountedSellingPrice * availableQuantity), 2) as inventory_retail_value
from zepto_raw
where outOfStock in ('TRUE', 'FALSE')
group by category
order by discounted_stockouts desc;