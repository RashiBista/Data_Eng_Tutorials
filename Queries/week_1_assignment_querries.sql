-- 1. How many rides are in the table?
SELECT COUNT(ride_id)
FROM rides_week1;

-- 2. List unique pickup cities in A to Z order
SELECT DISTINCT pickup_city
FROM rides_week1
ORDER BY pickup_city ASC;

-- 3. Show the 5 most expensive completed rides
-- NULLS LAST: PostgreSQL puts NULLs first in a DESC sort, which would push out real fares.
SELECT * FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY fare_amount DESC NULLS LAST
LIMIT 5;

-- 4. Count rides with no rating. What could this mean?
SELECT COUNT(ride_id)
FROM rides_week1
WHERE rating IS NULL;
-- The rating column has no NOT NULL constraint, so a ride can be stored without a rating.
-- A missing rating most likely means the rating was skipped, or the ride was
-- cancelled and could never be rated. Breaking the count down by status shows which:
SELECT ride_status, COUNT(ride_id) AS unrated_rides
FROM rides_week1
WHERE rating IS NULL
GROUP BY ride_status
ORDER BY unrated_rides DESC;

-- 5. Show the 10 most recent completed rides
SELECT ride_id, ride_status, requested_at
FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY requested_at DESC NULLS LAST
LIMIT 10;

-- 6. Count rides by ride_status
SELECT ride_status, COUNT(ride_id) AS ride_count
FROM rides_week1
GROUP BY ride_status
ORDER BY ride_count DESC;

-- 7. Find the total fare for completed rides
SELECT SUM(fare_amount) AS total_complete
FROM rides_week1
WHERE ride_status = 'completed';

-- 8. Find the rides where pickup_city and dropoff_city are the same
SELECT ride_id, driver_name, pickup_city, dropoff_city
FROM rides_week1
WHERE dropoff_city ILIKE pickup_city;  -- This will work for case sensitivity as well(but wont be effective against case like ktm,Kathmandu)
-- WHERE pickup_city = dropoff_city is case-sensitive: it matches Kathmandu = Kathmandu
-- but not Kathmandu = kathmandu.
-- ILIKE ignores case, but it treats % and _ in the city name as wildcards.
-- LOWER(TRIM(...)) gives an exact match that ignores case and extra spaces.