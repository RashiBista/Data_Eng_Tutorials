--1. How many rides are in the table----
SELECT COUNT(ride_id)
FROM rides_week1;

--2. List unique pickup cities in A to Z order
SELECT DISTINCT pickup_city
FROM rides_week1
ORDER BY pickup_city ASC;

-- 3. Show the 5 most expensive completed rides
SELECT * FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY fare_amount DESC
LIMIT 5;

-- 4. Count rides with no rating. What could this mean?
SELECT COUNT(ride_id)
FROM rides_week1
WHERE rating is NULL;
----- The main reason as to why there are entries with null rating could refer to the fact that it does not have constraints(like not null, etc.) due to which it can accet null entries------

-- 5. Show the 10 most recent completed rides
SELECT ride_id,ride_status,requested_at
FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY requested_at DESC
LIMIT 10;

-- 6. Count rides by ride_status 
SELECT COUNT(ride_id),ride_status
FROM rides_week1
GROUP BY ride_status;

-- 7. Find the total fare for completed rides.
SELECT SUM(fare_amount) AS total_complete
FROM rides_week1
WHERE ride_status = 'completed';

-- 8. Find the rides where pickup_city and dropoff_city are the same.
SELECT ride_id, driver_name, pickup_city, dropoff_city
FROM rides_week1
-- WHERE pickup_city = dropoff_city -- This querry works is every entry for dropffcity and the pickup city have the same pattern of entry (eg: Kathmandu=Kathmandu or kathmandu=kathmandu but it might not reconize Kathmandu=kathmandu)
WHERE dropoff_city ILIKE pickup_city;  -- This will work for case sensitivity as well(but wont be effective against case like ktm,Kathmandu)
-- In postgreSQL there