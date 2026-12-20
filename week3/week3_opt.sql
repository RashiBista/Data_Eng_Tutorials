--Index creation
CREATE INDEX idx_rides_dname
ON rides_week1(driver_name);


------------ Inspect indexes on table ------------
SELECT indexname,indexdef
FROM pg_indexes
WHERE tablename = 'rides_week1';

----------- Explain ------------------------
EXPLAIN
SELECT rating, ride_status
FROM rides_week1
WHERE driver_name = 'Ram Sharma';

--Explain analyze : this will provide more details like filters, rows, buffers, etc. along with the order of execution it provides only estimate --
EXPLAIN ANALYZE
SELECT *
FROM rides_week1
WHERE driver_name = 'Ram Sharma';
