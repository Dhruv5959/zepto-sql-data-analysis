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