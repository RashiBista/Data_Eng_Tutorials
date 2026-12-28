-- Replace SELECT * with the required columns.
-- ● Create an index on cities.
-- ● Run EXPLAIN ANALYZE before and after indexing.
-- ● Compare plan nodes and actual execution time.
-- ● Explain why PostgreSQL may still choose a sequential scan.


----Explain analyze before indexing
EXPLAIN ANALYZE
SELECT pickup_city, dropoff_city
FROM rides_week1
WHERE dropoff_city = 'Lalitpur';

---After indexing
CREATE INDEX rcity_indexes
on rides_week1(dropoff_city,pickup_city);

EXPLAIN ANALYZE
SELECT pickup_city, dropoff_city
FROM rides_week1
WHERE dropoff_city = 'Lalitpur';

