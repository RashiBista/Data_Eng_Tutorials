# Sales Data Warehouse and Pandas Analysis

## overview

This document contains:

1.  PostgreSQL table creation SQL for a Star Schema.
2.  The staging-table structure used to import the original CSV.
3.  A Pandas workflow for cleaning and analysing the original CSV.
4.  Matplotlib visualizations for the analysis results.

**Dataset:** [`raw_saless.csv`](raw_saless.csv)\
**Database:** `Sales_Data_Warehouse`\
**Pandas notebook:** [`analysis_sales_data.ipynb`](analysis_sales_data.ipynb)

## Project files

- [Sales data CSV](raw_saless.csv)
- [Pandas data analysis notebook](analysis_sales_data.ipynb)
- [Star Schema image](star.png)
- [Staging-table and profiling SQL](raw_tbl_querries.sql)
- [Warehouse table creation and loading SQL](warehouse_design_datainsterting.sql)

> **Important:** The Pandas analysis below reads the original CSV
> directly. It does not query the PostgreSQL Star Schema. The staging
> table and dimension tables were created in PostgreSQL, but the
> `fact_sales` table has not yet been populated.

------------------------------------------------------------------------

## 2. Source CSV columns

The CSV contains the following 17 columns:

  Column            Description
  ----------------- -----------------------------------------------------
  `sale_id`         Source transaction identifier
  `order_date`      Date of the transaction
  `customer_name`   Customer name
  `gender`          Customer gender
  `age_group`       Customer age group
  `segment`         Product/customer segment as supplied in the dataset
  `product_name`    Product name
  `category`        Product category
  `quantity`        Quantity recorded for the transaction
  `unit_price`      Selling price per unit
  `unit_cost`       Cost per unit
  `discount_pct`    Discount percentage
  `sales_amount`    Recorded sales amount
  `store_name`      Store name
  `city`            Store city
  `country`         Store country
  `store_type`      Store type

------------------------------------------------------------------------

# Part A --- PostgreSQL Star Schema

## 3. Star Schema design
[Star Schema diagram](star.png)
The design uses one central fact table and five dimension tables.

### Fact table

**`fact_sales`** stores measurable transaction data:

-   `quantity`
-   `unit_price`
-   `unit_cost`
-   `discount_pct`
-   `sales_amount`

It also stores foreign keys to the dimensions and the original `sale_id`
from the CSV.

### Dimension tables

  -----------------------------------------------------------------------
  Dimension table         Attributes              Purpose
  ----------------------- ----------------------- -----------------------
  `dim_date`              `date_id`, `order_date` Describes when a sale
                                                  occurred

  `dim_product`           `product_id`,           Describes the product
                          `product_name`,         
                          `segment`, `category`   

  `dim_customer`          `customer_id`,          Describes the customer
                          `customer_name`,        
                          `gender`, `age_group`   

  `dim_store`             `store_id`,             Describes the store
                          `store_name`,           
                          `store_type`            

  `dim_country`           `country_id`, `city`,   Describes the store
                          `country`               location
  -----------------------------------------------------------------------

The dimension tables contain descriptive attributes used to group,
filter and interpret sales. The fact table contains transaction-level
measures that can be aggregated.

### Star Schema relationship overview

``` text
                  dim_date
                     |
dim_product --- fact_sales --- dim_customer
                     |
                 dim_store
                     |
                dim_country
```
```
 !dim_country is not the child/is not linked to dim store here !
```
Each dimension's primary key is referenced by the corresponding foreign
key in `fact_sales`.

## **Reasoning behind the fact table**

### `fact_sales`

Selected `fact_sales` as the central fact table because the primary
purpose of the dataset is to record and analyse sales transactions.

It contains measurable values such as:

- Quantity sold
- Unit price
- Unit cost
- Discount percentage
- Sales amount

These attributes represent numerical business events that can be
aggregated to answer analytical questions.

**Why is it necessary?**

Without the fact table, there would not be a central place to store and
analyse sales measurements. It connects the descriptive dimensions and
allows us to calculate total revenue, total quantity, and other
sales-related metrics.

## **Reasoning behind the dimension tables**

### `dim_date`

**Attributes:** `date_id`, `order_date`

**Why was it choosen?**

Selected the date dimension because analysing sales over time is an
important requirement in a retail business. It allows us to examine
sales based on transaction dates and identify patterns across different
periods.

**What analysis does it support?**

- Sales by day, month, or year
- Identifying periods with higher sales
- Comparing sales across different dates
- Analysing historical sales trends

For example, we can determine which month generates the highest revenue.

### `dim_product`

**Attributes:** `product_id`, `product_name`, `segment`, `category`

**Why was it choosen ?**

The product dimension was choosen  because products are the primary items
involved in sales transactions. Storing product information separately
allows us to analyse sales from different product-related perspectives.

**What analysis does it support?**

- Identifying the highest-revenue product
- Finding the best-performing product category
- Comparing sales between product categories
- Analysing sales by product segment

For example, we can determine whether Electronics or Grocery generates
more revenue.

### `dim_customer`

**Attributes:** `customer_id`, `customer_name`, `gender`, `age_group`

**Why was it choosen?**

The customer dimension is choosen because understanding customer
purchasing behaviour is important for business analysis. Keeping gender
and age-group information in a separate dimension allows us to analyse
sales according to customer characteristics.

**What analysis does it support?**

- Comparing sales revenue by gender
- Identifying popular product categories for each gender
- Analysing purchasing patterns across age groups
- Understanding customer segments

For example, we can identify which product category generates the
highest sales revenue for each gender.

### `dim_store`

**Attributes:** `store_id`, `store_name`, `store_type`

**Why was it choosen?**

The store dimension was choosen because the dataset contains information
about the stores where transactions take place. Separating store
information allows us to compare store performance and store types.

**What analysis does it support?**

- Identifying the highest-revenue store
- Comparing sales between stores
- Analysing sales based on store type
- Identifying stores with higher transaction activity

For example, we can determine which store generates the highest total
revenue.

### `dim_country`

**Attributes:** `country_id`, `city`, `country`

**Why was it choosen?**

The country dimension is choosen  because geographical information helps
us understand how sales are distributed across locations. The dataset
contains both city and country information, allowing analysis at
different geographical levels.

**What analysis does it support?**

- Comparing revenue between countries
- Identifying cities with higher sales
- Analysing geographical sales distribution
- Understanding regional sales performance

For example, we can identify which country contributes the highest sales
revenue.

## 4. Create the database

Create a database in pgAdmin named:

``` sql
CREATE DATABASE "Sales_Data_Warehouse";
```
The remaining table-creation statements after connecting to the
database.

## 5.The staging table

The staging table keeps the original CSV values as text before they are
transformed into the warehouse tables. The complete staging and profiling
queries are in [raw_tbl_querries.sql](raw_tbl_querries.sql).

``` sql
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
```

Imported [`raw_saless.csv`](raw_saless.csv) into `raw_sales_staging` using pgAdmin's
Import/Export Data option.

checked the imported row count:

``` sql
SELECT COUNT(*) AS total_rows
FROM raw_sales_staging;
```

The dataset used in this project contains **1,025 rows**.

## 6. Create the dimension tables

The following statements define the five dimensions. Pks are
generated automatically using identity columns. The complete warehouse
table-creation and loading statements are in
[warehouse_design_datainsterting.sql](warehouse_design_datainsterting.sql).

``` sql
CREATE TABLE dim_date (
    date_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_date DATE UNIQUE NOT NULL
);

CREATE TABLE dim_product (
    product_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name TEXT,
    segment TEXT,
    category TEXT
);

CREATE TABLE dim_customer (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_name TEXT,
    gender TEXT,
    age_group TEXT
);

CREATE TABLE dim_store (
    store_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_name TEXT,
    store_type TEXT
);

CREATE TABLE dim_country (
    country_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    city TEXT,
    country TEXT
);
```

## 7. Create the fact table

The fact table references the five dimensions through foreign keys.

``` sql
CREATE TABLE fact_sales (
    fact_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sale_id TEXT,

    date_id INTEGER REFERENCES dim_date(date_id),
    product_id INTEGER REFERENCES dim_product(product_id),
    customer_id INTEGER REFERENCES dim_customer(customer_id),
    store_id INTEGER REFERENCES dim_store(store_id),
    country_id INTEGER REFERENCES dim_country(country_id),

    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    unit_cost NUMERIC(12, 2),
    discount_pct NUMERIC(7, 2),
    sales_amount NUMERIC(14, 2)
);
```

`fact_id` is the warehouse's unique row identifier. `sale_id` is
retained as the source identifier; it is not defined as unique because
duplicate source sale IDs were found during profiling.

Negative quantities should not automatically be removed. They may
represent returns or adjustments in the source data.

## 9. Current database status

The following objects have been created and checked in pgAdmin:

-   `raw_sales_staging`
-   `dim_date`
-   `dim_product`
-   `dim_customer`
-   `dim_store`
-   `dim_country`
-   `fact_sales`

Previously observed dimension row counts:

  Table              Rows
  ---------------- ------
  `dim_date`          542
  `dim_product`       115
  `dim_customer`      228
  `dim_store`           5
  `dim_country`         7

The staging table contains 1,025 rows. The fact table is created but has
not yet been populated. The dimension counts are the counts observed
during the project and may change if the tables are reloaded.

------------------------------------------------------------------------

# Part B --- Pandas Analysis of the Original CSV

The complete notebook is available at
[analysis_sales_data.ipynb](analysis_sales_data.ipynb). It uses
[`raw_saless.csv`](raw_saless.csv), which contains 1,025 source records.
The notebook contains the Pandas code, calculations, and charts; the
sections below summarize only the analysis results.

## 10. Analysis 1 --- Sales revenue by product category

The sales values were grouped by category and summed to find the category
with the highest total recorded revenue.

| Rank | Category | Total sales revenue |
|---:|---|---:|
| 1 | Electronics | 204,426.50 |
| 2 | Furniture | 138,494.50 |
| 3 | Clothing | 11,468.25 |
| 4 | Grocery | 2,880.70 |

**Result:** Electronics is the highest-revenue product category, with
**204,426.50** in total recorded sales. Furniture ranks second with
**138,494.50**. This indicates that electronics contribute the largest
share of the sales revenue in the source dataset.

## 11. Analysis 2 --- Highest-revenue category for each gender

The data was grouped by gender and category, and the largest category
sales total was selected within each gender group.

| Gender | Highest-revenue category | Total sales revenue |
|---|---|---:|
| Female | Electronics | 112,722.50 |
| Male | Electronics | 88,714.00 |
| Unknown | Electronics | 2,990.00 |

**Result:** Electronics is the highest-revenue category for Female, Male,
and Unknown gender groups. Its lead is greatest for Female records, while
Male records contribute the second-highest result. The Unknown group has
the smallest revenue total because it contains fewer or less substantial
transactions than the other groups.

## 12. Analysis 3 --- Most frequently purchased product for each gender

The quantity and transaction-frequency interpretations are different:

- **Net quantity:** sums the `quantity` values for each product and gender.
- **Transaction frequency:** counts the number of source rows for each
  product and gender.

Because the source contains negative quantities that may represent returns
or adjustments, net quantity should not be described as the number of
purchases.

### Net quantity result

| Gender | Product | Net quantity |
|---|---|---:|
| Female | Sofa | 114 |
| Male | Study Table | 129 |
| Unknown | Jeans | 13 |

### Transaction-frequency result

| Gender | Most frequent product | Transaction rows |
|---|---|---:|
| Female | Smartphone | 36 |
| Male | Tea 500g | 44 |
| Unknown | Jacket | 4 |

**Result:** The rankings differ according to the interpretation. Sofa has
the highest net quantity for Female records, but Smartphone appears in the
most Female transaction rows. Study Table has the highest net quantity for
Male records, but Tea 500g appears in the most Male transaction rows.
For Unknown gender records, Jeans has the highest net quantity and Jacket
appears most frequently.

Use **transaction rows** when answering "which product appears most
frequently," and use **net quantity** when answering which product has the
largest summed quantity.

## Conclusion

The analysis shows that **Electronics** is the leading product category
and has the highest revenue for every gender group. The source CSV contains
1,025 records, and negative quantity values should be interpreted carefully
as possible returns or adjustments.

The database schema and the Pandas analysis serve different purposes:
PostgreSQL documents the dimensional warehouse design, while
[analysis_sales_data.ipynb](analysis_sales_data.ipynb) contains the
Pandas calculations and visualizations.

------------------------------------------------------------------------
