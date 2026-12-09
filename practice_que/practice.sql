--1. Find rides that start or end in Pokhara
SELECT ride_id, driver_name,fare_amount
FROM rides_week1
WHERE dropoff_city = 'Pokhara' OR pickup_city = 'Pokhara';

--2. Find rides with a fare between 500 and 900, sorted from highest to lowest
SELECT *
FROM rides_week1
WHERE fare_amount BETWEEN 500 AND 900
ORDER BY fare_amount DESC;

--3. Show the 5 most expensive completed rides
SELECT *
FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY fare_amount DESC
LIMIT 5;

--4. Find rides with no rating and count how many there are
SELECT COUNT(*) AS unrated_rides
FROM rides_week1
WHERE rating is NULL;

--5. Show the 10 most recent rides, including their status
SELECT ride_id, driver_name,pickup_city,ride_status,requested_at
FROM rides_week1
ORDER BY requested_at DESC
LIMIT 10;

--6. Find all rides where the pickup city starts with the letter B
SELECT *
FROM rides_week1
WHERE pickup_city LIKE 'B%';

--7. Challenge: show rides where pickup_city and dropoff_city are the same
SELECT *
FROM rides_week1
WHERE pickup_city = dropoff_city;
