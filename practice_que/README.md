# Practice Questions

All queries run against the `rides_week1` table (PostgreSQL), which has these columns:
`ride_id`, `driver_name`, `pickup_city`, `dropoff_city`, `fare_amount`, `rating`, `ride_status`, `requested_at`.

Full SQL file: [practice.sql](practice.sql)

## 1. Find rides that start or end in Pokhara

Returns rides where either the pickup or the dropoff city is Pokhara.

```sql
SELECT ride_id, driver_name, fare_amount
FROM rides_week1
WHERE dropoff_city = 'Pokhara' OR pickup_city = 'Pokhara';
```

![Output of practice question 1](../Output/Practice_1.png)

## 2. Find rides with a fare between 500 and 900, sorted from highest to lowest

`BETWEEN` includes both ends, so fares of exactly 500 and 900 are kept.

```sql
SELECT *
FROM rides_week1
WHERE fare_amount BETWEEN 500 AND 900
ORDER BY fare_amount DESC;
```

![Output of practice question 2](../Output/practice2.png)

## 3. Show the 5 most expensive completed rides

Keeps only completed rides, sorts them by fare from highest to lowest, and returns the top 5.

```sql
SELECT *
FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY fare_amount DESC
LIMIT 5;
```

![Output of practice question 3](../Output/practice3.png)

## 4. Find rides with no rating and count how many there are

Counts rides where `rating` is empty (`NULL`). Use `IS NULL`, not `= NULL`, which never matches.

```sql
SELECT COUNT(*) AS unrated_rides
FROM rides_week1
WHERE rating IS NULL;
```

![Output of practice question 4](../Output/practice4.png)

## 5. Show the 10 most recent rides, including their status

Sorts all rides by request time from newest to oldest and returns the top 10.

```sql
SELECT ride_id, driver_name, pickup_city, ride_status, requested_at
FROM rides_week1
ORDER BY requested_at DESC
LIMIT 10;
```

![Output of practice question 5](../Output/practice5.png)

## 6. Find all rides where the pickup city starts with the letter B

`LIKE 'B%'` matches any city that starts with a capital B. `%` stands for any run of characters.

```sql
SELECT *
FROM rides_week1
WHERE pickup_city LIKE 'B%';
```

![Output of practice question 6](../Output/Practice6.png)

## 7. Challenge: show rides where pickup_city and dropoff_city are the same

Compares the two columns in the same row. The match is exact, so `Kathmandu` and `kathmandu` count as different cities.

```sql
SELECT *
FROM rides_week1
WHERE pickup_city = dropoff_city;
```

![Output of practice question 7](../Output/practice7.png)
