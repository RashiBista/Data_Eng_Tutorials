
import os
from pathlib import Path

import psycopg2 as pg
from dotenv import load_dotenv

# Load .env file
load_dotenv(Path(__file__).resolve().parent.parent / ".env")


# 1. VIEW RECORDS
def view_records(cursor, limit: int):
    query = """
        SELECT *
        FROM rides
        ORDER BY ride_id
        LIMIT %s
    """

    cursor.execute(query, (limit,))
    return cursor.fetchall()


# 2. INSERT RECORD
def insert_value(cursor, id: int, name: str,
                 pickup_city: str, dropoff_city: str,
                 fare: float, rating: float,
                 status: str, requested_at):

    query = """
        INSERT INTO rides
        (ride_id, driver_name, pickup_city, dropoff_city,
         fare_amount, rating, ride_status, requested_at)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
        RETURNING ride_id, driver_name, fare_amount, ride_status
    """

    cursor.execute(query, (
        id, name, pickup_city, dropoff_city,
        fare, rating, status, requested_at
    ))

    return cursor.fetchone()


# 3. UPDATE RECORD
def update_value(cursor, id: int):

    print("""
    1. Driver name
    2. Pickup city
    3. Dropoff city
    4. Fare amount
    5. Ride status
    6. Rating
    7. Exit
    """)

    choice = input("Enter your choice: ")

    columns = {
        "1": ("driver_name", str),
        "2": ("pickup_city", str),
        "3": ("dropoff_city", str),
        "4": ("fare_amount", float),
        "5": ("ride_status", str),
        "6": ("rating", float)
    }

    if choice == "7":
        return None

    if choice not in columns:
        print("Invalid choice!")
        return None

    column, data_type = columns[choice]

    try:
        new_value = data_type(input("Enter new value: "))

        query = f"""
            UPDATE rides
            SET {column} = %s
            WHERE ride_id = %s
            RETURNING *
        """

        cursor.execute(query, (new_value, id))
        return cursor.fetchone()

    except ValueError:
        print("Invalid value!")
        return None


# 4. DELETE RECORD
def delete_value(cursor, id: int):

    cursor.execute(
        """
        DELETE FROM rides
        WHERE ride_id = %s
        RETURNING ride_id
        """,
        (id,)
    )

    return cursor.fetchone()

# 5. Main menu

def main_menu(cursor, conn):

    while True:

        print("""
        ================================
             RIDE MANAGEMENT SYSTEM
        ================================

        1. View  rides
        2. Insert a new ride
        3. Update an existing ride
        4. Delete a ride
        5. Exit
        """)

        choice = input("Enter your choice: ")

        try:

            if choice == "1":
                limit = int(input("How many records to display? "))

                records = view_records(cursor, limit)

                if records:
                    for ride in records:
                        print(ride)
                else:
                    print("No records found!")

            elif choice == "2":

                ride_id = int(input("Enter ride ID: "))
                name = input("Enter driver name: ")
                pickup = input("Enter pickup city: ")
                dropoff = input("Enter dropoff city: ")
                fare = float(input("Enter fare: "))
                rating = float(input("Enter rating: "))
                status = input("Enter ride status: ")
                requested_at = input("Enter requested time (HH:MM:SS): ")

                result = insert_value(
                    cursor, ride_id, name, pickup,
                    dropoff, fare, rating, status, requested_at
                )

                conn.commit()
                print("Ride inserted:", result)

            elif choice == "3":

                ride_id = int(input("Enter ride ID to update: "))

                result = update_value(cursor, ride_id)

                if result:
                    conn.commit()
                    print("Ride updated:", result)
                else:
                    print("No matching ride updated.")

            elif choice == "4":

                ride_id = int(input("Enter ride ID to delete: "))

                result = delete_value(cursor, ride_id)

                if result:
                    conn.commit()
                    print("Ride deleted:", result)
                else:
                    print("Ride not found!")

            elif choice == "5":

                print("Exiting Ride Management System...")
                break

            else:
                print("Invalid choice! Please select 1-5.")

        except (ValueError, pg.Error) as e:

            conn.rollback()
            print("Operation failed:", e)


# 6. DATABASE CONNECTION
try:
    conn = pg.connect(
        host="localhost",
        port=5432,
        user="postgres",
        database="assignment_4",
        password=os.environ["DB_PASSWORD"]
    )

    cursor = conn.cursor()

    print("Connected to the database!")

    main_menu(cursor, conn)

except KeyError as e:
    print("Missing variable in .env:", e)

except pg.Error as e:
    print("Database error:", e)

finally:
    if cursor is not None:
        cursor.close()

    if conn is not None:
        conn.close()

    print("Database connection closed.")