# Data Engineering Tutorials/Assignments/querries

## Week 1 Assignment

All queries run against the `rides_week1` table (PostgreSQL), which has these columns:
`ride_id`, `driver_name`, `pickup_city`, `dropoff_city`, `fare_amount`, `rating`, `ride_status`, `requested_at`.

Full SQL file: [Queries/week_1_assignment_querries.sql](Queries/week_1_assignment_querries.sql)

### 1. How many rides are in the table?

Counts every ride in the table.

```sql
SELECT COUNT(ride_id)
FROM rides_week1;
```

![Output of question 1](Output/Output1.png)

### 2. List unique pickup cities in A to Z order

Returns each pickup city once, sorted alphabetically.

```sql
SELECT DISTINCT pickup_city
FROM rides_week1
ORDER BY pickup_city ASC;
```

![Output of question 2](Output/output2.png)

### 3. Show the 5 most expensive completed rides

Keeps only completed rides, sorts them by fare from highest to lowest, and returns the top 5. The result is also saved as CSV in [Output/Output3](Output/Output3).

```sql
SELECT * FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY fare_amount DESC NULLS LAST
LIMIT 5;
```

![Output of question 3](Output/Output3.png)

### 4. Count rides with no rating. What could this mean?

Counts rides where `rating` is empty (`NULL`). The `rating` column has no `NOT NULL` constraint, so rides can be stored without a rating.

A missing rating most likely means the rider skipped rating the ride, or the ride was cancelled and could never be rated. The second query breaks the count down by status to show which.

```sql
SELECT COUNT(ride_id)
FROM rides_week1
WHERE rating IS NULL;

SELECT ride_status, COUNT(ride_id) AS unrated_rides
FROM rides_week1
WHERE rating IS NULL
GROUP BY ride_status
ORDER BY unrated_rides DESC;
```

![Output of question 4](Output/Output4.png)

### 5. Show the 10 most recent completed rides

Keeps only completed rides, sorts them by request time from newest to oldest, and returns the top 10.

```sql
SELECT ride_id, ride_status, requested_at
FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY requested_at DESC NULLS LAST
LIMIT 10;
```

![Output of question 5](Output/Output5.png)

### 6. Count rides by ride_status

Groups the rides by status, counts the rides in each group, and lists the largest group first.

```sql
SELECT ride_status, COUNT(ride_id) AS ride_count
FROM rides_week1
GROUP BY ride_status
ORDER BY ride_count DESC;
```

![Output of question 6](Output/Output6.png)

### 7. Find the total fare for completed rides

Adds up the fares of all completed rides.

```sql
SELECT SUM(fare_amount) AS total_complete
FROM rides_week1
WHERE ride_status = 'completed';
```

![Output of question 7](Output/Output7.png)

### 8. Find the rides where pickup_city and dropoff_city are the same

Lowercases and trims both cities before comparing them, so `Kathmandu` matches `kathmandu ` (with a trailing space). A plain `=` is case-sensitive and would miss those, and `ILIKE` treats `%` and `_` in a city name as wildcards. None of these catch abbreviations such as `KTM` vs `Kathmandu`.

```sql
SELECT ride_id, driver_name, pickup_city, dropoff_city
FROM rides_week1
WHERE LOWER(TRIM(dropoff_city)) = LOWER(TRIM(pickup_city));
```

![Output of question 8](Output/Output8.png)
