# Create a simple Python program that simulates a ride-booking system.
# Your program should:
# 1. Ask the user for their name.
# 2. Display available destinations.
# 3. Ask the user to select a destination.
# 4. Calculate the fare based on the selected destination.
# 5. Ask the user whether they want to confirm the ride.
# 6. Display a booking confirmation or cancellation message.
# Requirements:
# ● Use variables.
# ● Use conditional statements.
# ● Use a list or dictionary.
# ● Use at least one loop.
# ● Use at least one function.

def user_input():
    user_name = input("Enter your name: ")
    return user_name
def calculate_fare(destination):
    fare_dict = {
        "Kathmandu": 500,
        "Pokhara": 800,
        "Lalitpur": 600,
        "Bhaktapur": 700,
        "Biratnagar": 1000
    }
    return fare_dict.get(destination, 0)

def show_destinations():
    destinations = ["Kathmandu", "Pokhara", "Lalitpur", "Bhaktapur", "Biratnagar"]
    print("Available destinations:")
    for i, destination in enumerate(destinations, start=1):
        print(f"{i}. {destination}")
    return destinations
# show_destinations()

def select_destination(destinations):
    while True:
        try:
            choice = int(input("\n Select a destination by entering the corresponding number:"))
            if 1 <= choice <= len(destinations):
                selected_destination = destinations[choice - 1]
                return selected_destination
            else:
                print("Invalid choice. Please select a valid destination number.")
        except ValueError:
            print("Invalid input. Please enter a number.")

name = user_input()
destinations = show_destinations()
selected_destination = select_destination(destinations)
fare = calculate_fare(selected_destination)

print("\n------------Ride Details------------")
print(f"Passenger Name: {name}")
print(f"Selected Destination: {selected_destination}")
print(f"Calculated Fare: {fare}")

confirmation = input("\nDo you want to confirm the ride? (yes/no): ").strip().lower()
if confirmation.lower() == "yes":
    print("\nRide confirmed! Thank you for booking with us.")
else:
    print("\nRide cancelled. Thank you for visiting.")
