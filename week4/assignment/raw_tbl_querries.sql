CREATE TABLE raw_sales_staging (
    sale_id TEXT,
    order_date TEXT,
    customer_name TEXT,
    gender TEXT,
    age_group TEXT,
    segment TEXT,
    product_name TEXT,
    category TEXT,
    quantity TEXT,
    unit_price TEXT,
    unit_cost TEXT,
    discount_pct TEXT,
    sales_amount TEXT,
    store_name TEXT,
    city TEXT,
    country TEXT,
    store_type TEXT
);

SELECT * 
FROM raw_sales_staging
LIMIT 15;


---Checking for duplicate ids---
SELECT 
	sale_id,
	COUNT(*) AS nocount
FROM raw_sales_staging
GROUP BY sale_id
HAVING COUNT(*) > 1;


SELECT
	COUNT(*) AS total_records
FROM raw_sales_staging;


--- Missing values---
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) - COUNT(gender) AS missing_gender,
	COUNT(*) - COUNT(age_group) AS missing_ag,
	COUNT(*) - COUNT(segment) AS missing_segment,
	COUNT(*) - COUNT(discount_pct) AS missing_discount,
	COUNT(*) - COUNT(city) AS missing_city
FROM raw_sales_staging;	

--- duplicate records---

SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT *
    FROM raw_sales_staging
    GROUP BY
        sale_id, order_date, customer_name, gender,
        age_group, segment, product_name, category,
        quantity, unit_price, unit_cost, discount_pct,
        sales_amount, store_name, city, country, store_type
    HAVING COUNT(*) > 1
) AS duplicates;


--inconsistent category---
SELECT 
	category,
	COUNT(*) AS occurance
FROM raw_sales_staging
GROUP BY category
ORDER BY LOWER(TRIM(category));

--- gender values ---
SELECT 
	gender,
	COUNT(*) AS occurance
FROM raw_sales_staging
GROUP BY gender;

--- country values ---
SELECT 
	country,
	COUNT(*) AS occurance
FROM raw_sales_staging 
GROUP BY country;

--- checking for -ve quantities---
SELECT *
FROM raw_sales_staging
-- WHERE quantity < 0;   it gave error as it is taking quantity as text
WHERE TRIM(quantity) ~ '^-?[0-9]+$'
	AND quantity :: INTEGER < 0;

-- negative discount ---
SELECT *
FROM raw_sales_staging
WHERE TRIM(discount_pct) ~ '^-?[0-9]+$'
  AND discount_pct::INTEGER < 0;

--- inspecting numeric values ---
SELECT 
	quantity,
	unit_price,
	unit_cost,
	discount_pct,
	sales_amount
FROM raw_sales_staging
LIMIT 20;

