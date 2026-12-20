# Create a function called calculate_fare() that accepts the distance travelled and returns the fare based on the following conditions:
# ● Up to 5 km: Rs. 100 per ride
# ● 6–10 km: Rs. 200 per ride
# ● More than 10 km: Rs. 300 per ride

def calculate_fare(distance):
    if distance <= 5:
        fare = 100
    elif 6 <= distance <= 10:
        fare = 200
    else:
        fare = 300
    return fare    
#to check weather the function is working properly or not
distance = float(input("Enter the distance traveled in kilometers: "))
fare = calculate_fare(distance)
print(f"The fare for {distance} km is Rs. {fare}")