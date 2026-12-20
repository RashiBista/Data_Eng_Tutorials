# Week 3 – Python Basics, PostgreSQL Connection & Query Optimization

This week covers Python fundamentals (lists, dictionaries, functions, conditionals, loops), connecting Python to PostgreSQL with `psycopg2`, and basic SQL query optimization using indexes and `EXPLAIN`.

## Folder Structure

```
week3/
├── README.md
├── codes/
│   ├── list.py               # Q1 – List operations on cities
│   ├── dict.py               # Q2 – Employee details using a dictionary
│   ├── avg_function.py       # Q3 – calculate_average() function
│   ├── fare_amt.py           # Q4 – calculate_fare() based on distance
│   ├── ride_booking.py       # Simple ride-booking simulation
│   ├── db_conn_test.py       # PostgreSQL connection test with psycopg2
│   ├── week3_opt.sql         # Indexing and EXPLAIN / EXPLAIN ANALYZE
│   └── assignment_que.ipynb  # Notebook with every question and its output
└── images/
    └── output_for_ride_booking.jpg
```

## Programs

| # | File | Description |
|---|------|-------------|
| 1 | [list.py](codes/list.py) | Builds a list of five cities, then displays it, adds a city, removes a city, prints the total count and loops through each city. |
| 2 | [dict.py](codes/dict.py) | Stores employee information (ID, Name, Department, Salary) in a dictionary and prints each key–value pair. |
| 3 | [avg_function.py](codes/avg_function.py) | `calculate_average()` returns the average of the numbers passed to it. |
| 4 | [fare_amt.py](codes/fare_amt.py) | `calculate_fare()` takes the distance travelled and returns the fare: up to 5 km → Rs. 100, 6–10 km → Rs. 200, more than 10 km → Rs. 300. |
| 5 | [ride_booking.py](codes/ride_booking.py) | Simple ride-booking simulator (see below). |
| 6 | [db_conn_test.py](codes/db_conn_test.py) | Connects to a local PostgreSQL database with `psycopg2` and prints the server version. |
| 7 | [week3_opt.sql](codes/week3_opt.sql) | Creates an index on `rides_week1(driver_name)`, inspects indexes via `pg_indexes`, and compares query plans with `EXPLAIN` and `EXPLAIN ANALYZE`. |

## Notebook with Outputs

All four assignment questions, with their code and outputs, are in one notebook:

📓 [assignment_que.ipynb](codes/assignment_que.ipynb)

## Simple Ride-Booking Simulator

[ride_booking.py](codes/ride_booking.py) simulates a ride-booking system. The program:

1. Asks the user for their name.
2. Displays the available destinations (Kathmandu, Pokhara, Lalitpur, Bhaktapur, Biratnagar).
3. Asks the user to select a destination by number, re-prompting on invalid input.
4. Calculates the fare for the chosen destination from a dictionary.
5. Shows the ride details and asks the user to confirm the ride.
6. Displays a booking confirmation or cancellation message.

It uses variables, conditional statements, a list and a dictionary, a `while` loop and `for` loop, and several functions (`user_input`, `show_destinations`, `select_destination`, `calculate_fare`).

### Output

![Ride booking simulator output](images/output_for_ride_booking.jpg)

## How to Run

```bash
cd week3/codes
python list.py
python dict.py
python avg_function.py
python fare_amt.py
python ride_booking.py
```

For the database test, install the driver and update the connection details in `db_conn_test.py`:

```bash
pip install psycopg2-binary
python db_conn_test.py
```

Run `week3_opt.sql` in PostgreSQL (psql, pgAdmin or DBeaver) against the database that contains the `rides_week1` table.
