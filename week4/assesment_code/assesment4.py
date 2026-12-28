
import os
from datetime import datetime

import psycopg2 as pg
from dotenv import load_dotenv

# Load variables from the .env file next to this script
load_dotenv()
conn = pg.connect(
        host="localhost",
        port=5432,
        user="postgres",
        database="Data_Eng_v",
        password=os.environ["DB_PASSWORD"]
    )
cursor = conn.cursor()
print("Connected to the database")

def get_all_rides(cursor):
 cursor.execute("SELECT * FROM rides")
 return cursor.fetchall()

def get_completed_rides(cursor):
 cursor.execute(
 "SELECT * FROM rides_week1 " \
 " WHERE ride_status = %s",
 ("completed",)
 )
 return cursor.fetchall()


def insert_value(cursor, id: int, name: str,
                 pickup_city: str, dropoff_city: str,
                 fare: float, status: str, requested_at):

    cursor.execute(
        """
        INSERT INTO rides_week1
        (ride_id, driver_name, pickup_city, dropoff_city,
         fare_amount, ride_status, requested_at)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        RETURNING ride_id, driver_name, fare_amount, ride_status
        """,
        (id, name, pickup_city, dropoff_city,
         fare, status, requested_at)
    )

    return cursor.fetchone()

def delete_value(cursor,id:int):
  cursor.execute(
   "DELETE FROM rides_week1 WHERE ride_id = %s",
          (id,)
  )

# Assessment 4: Reusable Database Operations

def get_all_rides(cursor):
    cursor.execute("""
        SELECT ride_id, driver_name, pickup_city, dropoff_city,
               fare_amount, ride_status, requested_at
        FROM rides_week1
    """)
    return cursor.fetchall()


def get_completed_rides(cursor):
    cursor.execute("""
        SELECT ride_id, driver_name, pickup_city, dropoff_city,
               fare_amount, ride_status, requested_at
        FROM rides_week1
        WHERE ride_status = %s
    """, ("completed",))

    return cursor.fetchall()


def insert_value(cursor, id: int, name: str,
                 pickup_city: str, dropoff_city: str,
                 fare: float, status: str, requested_at):

    cursor.execute("""
        INSERT INTO rides_week1
        (ride_id, driver_name, pickup_city, dropoff_city,
         fare_amount, ride_status, requested_at)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        RETURNING ride_id, driver_name, fare_amount, ride_status
    """, (id, name, pickup_city, dropoff_city,
          fare, status, requested_at))

    return cursor.fetchone()


def delete_value(cursor, id: int):
    cursor.execute("""
        DELETE FROM rides_week1
        WHERE ride_id = %s
        RETURNING ride_id, driver_name, fare_amount, ride_status
    """, (id,))

    return cursor.fetchone()


def update_value(cursor, id: int, fare: float):
    cursor.execute("""
        UPDATE rides_week1
        SET fare_amount = %s
        WHERE ride_id = %s
        RETURNING ride_id, driver_name, fare_amount, ride_status
    """, (fare, id))

    return cursor.fetchone()


# Test 1: Get all rides
print("\n--- TEST 1: Get All Rides ---")
result = get_all_rides(cursor)
print(result)


# Test 2: Get completed rides
print("\n--- TEST 2: Get Completed Rides ---")
result = get_completed_rides(cursor)
print(result)


# Test 3: Insert a new ride
print("\n--- TEST 3: Insert Ride ---")
result = insert_value(
    cursor,
    105,
    "Ramesh",
    "Bhaktapur",
    "Kathmandu",
    350.0,
    "completed",
    "2026-12-28 14:30:00"
)
print("Inserted:", result)
conn.commit()


# Test 4: Update ride fare
print("\n--- TEST 4: Update Ride ---")
result = update_value(cursor, 105, 500.0)
print("Updated:", result)
conn.commit()


# Test 5: Delete a ride
print("\n--- TEST 5: Delete Ride ---")
result = delete_value(cursor, 105)
print("Deleted:", result)
conn.commit()


# Test 6: Update a non-existing ride
print("\n--- TEST 6: Update Non-existing Ride ---")
result = update_value(cursor, 999, 600.0)
print("Result:", result)


# Test 7: Delete a non-existing ride
print("\n--- TEST 7: Delete Non-existing Ride ---")
result = delete_value(cursor, 999)
print("Result:", result)