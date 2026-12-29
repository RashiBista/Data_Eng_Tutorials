CREATE TABLE rides(
	ride_id INT PRIMARY KEY NOT NULL,
	driver_name VARCHAR(50) NOT NULL,
	pickup_city VARCHAR(50) NOT NULL,
	dropoff_city VARCHAR(50) NOT NULL,
	fare_amount FLOAT NOT NULL,
	rating	FLOAT,
	ride_status VARCHAR(50),
	requested_at TIME NOT NULL
);
SELECT * FROM rides;

----Creating index---
CREATE INDEX city_index
ON rides(dropoff_city,pickup_city);

EXPLAIN ANALYZE
SELECT *
FROM rides
WHERE pickup_city = 'Kathmandu' AND dropoff_city = 'Lalitpur';


CREATE INDEX idx_status
ON rides(ride_status);

EXPLAIN ANALYZE 
SELECT * 
FROM rides
WHERE ride_status = 'incomplete';