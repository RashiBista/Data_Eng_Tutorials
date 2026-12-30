
-- 1. Date Dimension
CREATE TABLE dim_date (
    date_id INTEGER  PRIMARY KEY,
    order_date DATE UNIQUE
);

-- 2. Product Dimension
CREATE TABLE dim_product (
    product_id INTEGER  PRIMARY KEY,
    product_name TEXT,
    segment TEXT,
    category TEXT
);

-- 3. Customer Dimension
CREATE TABLE dim_customer (
    customer_id INTEGER  PRIMARY KEY,
    customer_name TEXT,
    gender TEXT,
    age_group TEXT
);

-- 4. Store Dimension
CREATE TABLE dim_store (
    store_id INTEGER PRIMARY KEY,
    store_name TEXT,
    store_type TEXT
);

-- 5. Country / Location Dimension
CREATE TABLE dim_country (
    country_id INTEGER PRIMARY KEY,
    city TEXT,
    country TEXT
);

-- 6. Sales Fact Table
CREATE TABLE fact_sales (
    fact_id BIGINT  PRIMARY KEY,
    sale_id TEXT,

    date_id INTEGER REFERENCES dim_date(date_id),
    product_id INTEGER REFERENCES dim_product(product_id),
    customer_id INTEGER REFERENCES dim_customer(customer_id),
    store_id INTEGER REFERENCES dim_store(store_id),
    country_id INTEGER REFERENCES dim_country(country_id),

    quantity INTEGER,
    unit_price NUMERIC(12,2),
    unit_cost NUMERIC(12,2),
    discount_pct NUMERIC(8,2),
    sales_amount NUMERIC(12,2)
);


SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


---- altered all the pks as identities so they can generate automatically -----
ALTER TABLE dim_product
ALTER COLUMN product_id
ADD GENERATED ALWAYS AS IDENTITY;

ALTER TABLE dim_customer
ALTER COLUMN customer_id
ADD GENERATED ALWAYS AS IDENTITY;

ALTER TABLE dim_store
ALTER COLUMN store_id
ADD GENERATED ALWAYS AS IDENTITY;

ALTER TABLE dim_country
ALTER COLUMN country_id
ADD GENERATED ALWAYS AS IDENTITY;

ALTER TABLE fact_sales
ALTER COLUMN fact_id
ADD GENERATED ALWAYS AS IDENTITY;

--- Inserting into dim table---
INSERT INTO dim_date(order_date)
SELECT DISTINCT
	CASE
		WHEN TRIM(order_date) ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
			THEN TO_DATE(TRIM(order_date), 'YYYY-MM-DD')
		WHEN TRIM(order_date) ~'[0-9]{2}/[0-9]{2}/[0-9]{4}$'
			THEN TO_DATE(TRIM(order_date), 'DD-MM-YYYY')
	END
FROM raw_sales_staging
WHERE NULLIF(TRIM(order_date), '') IS NOT NULL
ON CONFLICT (order_date) DO NOTHING;

---verifying---
SELECT * 
FROM dim_date
ORDER BY order_date;


---- addind data to dim_product---
INSERT INTO dim_product(
	product_name, 
	segment, 
	category
)

SELECT DISTINCT
	NULLIF(TRIM(product_name), ''),
	NULLIF(TRIM(segment), ''),
	NULLIF(TRIM(category), '')

FROM raw_sales_staging
WHERE NULLIF(TRIM(product_name), '') IS NOT NULL
ON CONFLICT DO NOTHING;

select * from dim_product;
SELECT COUNT(*) AS total_products
FROM dim_product;


---- addind values to dim_customer--
INSERT INTO dim_customer (
    customer_name,
    gender,
    age_group
)
SELECT DISTINCT
    NULLIF(TRIM(customer_name), ''),
    INITCAP(NULLIF(TRIM(gender), '')),
    INITCAP(NULLIF(TRIM(age_group), ''))
FROM raw_sales_staging
WHERE NULLIF(TRIM(customer_name), '') IS NOT NULL
ON CONFLICT DO NOTHING;

SELECT COUNT(*) AS total_customers
FROM dim_customer;


--populating store---
INSERT INTO dim_store (
    store_name,
    store_type
)
SELECT DISTINCT
    NULLIF(TRIM(store_name), ''),
    INITCAP(NULLIF(TRIM(store_type), ''))
FROM raw_sales_staging
WHERE NULLIF(TRIM(store_name), '') IS NOT NULL;

SELECT COUNT(*) AS total_stores
FROM dim_store;


--- populating dim_country---
INSERT INTO dim_country (
    city,
    country
)
SELECT DISTINCT
    INITCAP(NULLIF(TRIM(city), '')),
    INITCAP(NULLIF(TRIM(country), ''))
FROM raw_sales_staging
WHERE NULLIF(TRIM(country), '') IS NOT NULL
  AND NULLIF(TRIM(city), '') IS NOT NULL;

SELECT COUNT(*) AS total_locations
FROM dim_country;

SELECT
    COUNT(*) AS total_staging_rows,
    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(order_date), '') IS NULL
    ) AS missing_dates,
    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(product_name), '') IS NULL
    ) AS missing_products,
    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(customer_name), '') IS NULL
    ) AS missing_customers,
    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(store_name), '') IS NULL
    ) AS missing_stores,
    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(city), '') IS NULL
           OR NULLIF(TRIM(country), '') IS NULL
    ) AS missing_locations
FROM raw_sales_staging;