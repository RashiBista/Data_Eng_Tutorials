# Create a list containing the names of five cities. Perform the following operations:
# ● Display the complete list.
# ● Add a new city.
# ● Remove one city.
# ● Display the total number of cities.
# ● Print each city using a loop.

cities = ["Kathmandu", "Pokhara", "Lalitpur", "Bhaktapur", "Biratnagar"]
print("All five cities are:\n")
print(cities)

# Add a new city.
cities.append("Dharan")
print("\nAfter adding Dharan, the cities are:\n")
print(cities)

# Remove one city.
cities.remove("Dharan")
print("\nAfter removing Dharan, the cities are:\n")
print(cities)

# Display the total number of cities.
print("\nTotal number of cities:", len(cities))

# Print each city using a loop.
print("\nPrinting each city:")
for city in cities:
    print(city)