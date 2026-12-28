# Assessment 3: Python + PostgreSQL
# Build a small Python program that interacts with the existing database.
# 1. Connect to the Ride Booking database.
# 2. Retrieve all rides and completed rides.
# 3. Insert a new test ride.
# 4. Update the fare for a test ride.
# 5. Delete the test ride.
# 6. Handle errors and close database resources.

import os
from datetime import datetime

import psycopg2 as pg
from dotenv import load_dotenv

# Load variables from the .env file next to this script
load_dotenv()

# ID used for the test ride_week1, well above the real ride IDs
TEST_RIDE_ID = 405

conn = None
cursor = None

try:
    # 1. Connect to the Ride Booking database
    conn = pg.connect(
        host="localhost",
        port=5432,
        user="postgres",
        database="Data_Eng_v",
        password=os.environ["DB_PASSWORD"]
    )
    cursor = conn.cursor()
    print("Connected to the database")

    # 2. Retrieve all rides and completed rides
    select_query = """
        SELECT ride_id, driver_name, pickup_city, dropoff_city, fare_amount, ride_status
        FROM rides_week1
    """

    cursor.execute(select_query + " ORDER BY ride_id")
    all_rides = cursor.fetchall()
    print(f"\nAll rides: {len(all_rides)}")
    for ride in all_rides:
        print(ride)

    cursor.execute(
        select_query + " WHERE ride_status = %s ORDER BY ride_id",
        ("completed",)
    )
    completed_rides = cursor.fetchall()
    print(f"\nCompleted rides: {len(completed_rides)}")
    for ride in completed_rides:
        print(ride)

    # 3. Insert a new test ride
    cursor.execute(
        """
        INSERT INTO rides_week1
        (ride_id, driver_name, pickup_city, dropoff_city, fare_amount, ride_status, requested_at)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
        RETURNING ride_id, driver_name, fare_amount, ride_status
        """,
        (TEST_RIDE_ID, "Rameshor Thapa", "Kathmandu", "Lalitpur", 250.50, "pending", datetime.now())
    )
    # RETURING  makes querries such as insert update or delete to hand back the rows it just changed( just like using SELECT on them)
    print("\nInserted:", cursor.fetchone())

    # 4. Update the fare for the test_ride
    cursor.execute(
        """
        UPDATE rides_week1
        SET fare_amount = %s
        WHERE ride_id = %s
        RETURNING ride_id, driver_name, fare_amount, ride_status
        """,
        (300.75, TEST_RIDE_ID)
    )
    print("Updated:", cursor.fetchone())

    # 5. Delete the test ride
    cursor.execute(
        "DELETE FROM rides_week1 WHERE ride_id = %s",
        (TEST_RIDE_ID,)
    )
    print("Deleted rows:", cursor.rowcount)

    # Save the changes only after every step has worked
    conn.commit()

# 6. Handle errors and close database resources
except KeyError as e:
    print("Missing variable in .env:", e)

except pg.Error as e:
    # Undo the insert, update and delete if any of them failed
    if conn is not None:
        conn.rollback()
    print("Database error:", e)

finally:
    if cursor is not None:
        cursor.close()
    if conn is not None:
        conn.close()
        print("Connection closed")
