# Week 4 Assessment 1: Query Optimization with an Index

## Task

1. Replace `SELECT *` with the required columns.
2. Create an index on cities.
3. Run `EXPLAIN ANALYZE` before and after indexing.
4. Compare plan nodes and actual execution time.
5. Explain why PostgreSQL may still choose a sequential scan.

All queries are in [assesment_1.sql](querries/assesment_1.sql) and run on the `rides_week1` table.

## 1. Selecting only the required columns

The query finds rides that end in Lalitpur. It names the two city columns instead of using `SELECT *`:

```sql
SELECT pickup_city, dropoff_city
FROM rides_week1
WHERE dropoff_city = 'Lalitpur';
```

This returns less data per row. It also means an index containing both columns can answer the query without reading the table (an index-only scan).

## 2. Before indexing

```sql
EXPLAIN ANALYZE
SELECT pickup_city, dropoff_city
FROM rides_week1
WHERE dropoff_city = 'Lalitpur';
```

![Query plan before indexing](images/select_analyze_before.jpg)

PostgreSQL used a sequential scan: it read all 101 rows, kept 9 and removed 92 with the filter.

## 3. Creating the index

```sql
CREATE INDEX rcity_indexes
ON rides_week1(dropoff_city, pickup_city);
```

`dropoff_city` comes first because the `WHERE` clause filters on it. `pickup_city` is included so that the index holds every column the query needs.

## 4. After indexing

The same `EXPLAIN ANALYZE` query was run again.

![Query plan after indexing](images/select_analyze_after.jpg)

PostgreSQL still used a sequential scan and did not use the new index.

## 5. Comparison

| Measure | Before index | After index |
|---|---|---|
| Plan node | Seq Scan | Seq Scan |
| Estimated cost | 0.00..3.26 | 0.00..3.26 |
| Estimated rows | 8 | 8 |
| Actual rows returned | 9 | 9 |
| Rows removed by filter | 92 | 92 |
| Table pages read (buffers) | 2 | 2 |
| Actual scan time | 0.020..0.026 ms | 0.054..0.081 ms |
| Planning time | 3.858 ms | 4.435 ms |
| Execution time | 0.048 ms | 0.190 ms |

The plan node, cost and pages read are identical, so the index did not change how the query ran. The second run was slower (0.190 ms against 0.048 ms), but the index did not cause this through the plan, since both runs did the same work. Differences this small are normal variation between single runs.

## 6. Why PostgreSQL may still choose a sequential scan

PostgreSQL estimates the cost of each possible plan and picks the cheapest. Having an index does not force it to be used.

- **The table is small.** This is the main reason here. All 101 rows fit in 2 pages, so a full scan costs only 3.26. With default settings, one random page read alone is costed at 4, so using the index is estimated to be more expensive.
- **Many rows match.** When a filter matches a large share of the table, reading it in order is cheaper than jumping between the index and the table. Here about 9% of rows match (9 of 101).
- **Statistics are out of date.** The planner relies on table statistics, so old ones can lead to a poor choice. Running `ANALYZE rides_week1;` refreshes them. That was not the problem here, as the estimate (8 rows) was close to the actual result (9 rows).

## Conclusion

The index did not improve this query because the table is too small to benefit from it, and the sequential scan was the right choice. On a much larger table, where only a small share of rows match, PostgreSQL would be likely to use `rcity_indexes`.
