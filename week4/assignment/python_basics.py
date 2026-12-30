total_fare = 0.0
#average_fare = 0.0
count = 0
rides = [
{"ride_id": 101, "driver": "Ram",
"fare": 450, "status": "completed"},
{"ride_id": 102, "driver": "Sita",
"fare": 300, "status": "cancelled"},
{"ride_id": 103, "driver": "Hari",
"fare": 700, "status": "completed"},
{"ride_id": 104, "driver": "Gita",
"fare": 500, "status": "completed"}
]

for ride in rides:
    total_fare += ride["fare"]
    count +=1

print(f"The total fare for the provided list is {total_fare}")

print(f"The average fare is {total_fare/count}")
