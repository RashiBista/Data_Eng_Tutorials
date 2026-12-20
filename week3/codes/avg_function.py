## 3.Write a function called calculate_average() that accepts three numbers and returns their average.

def calculate_average(numbers):
    if not numbers:
        return 0
    return sum(numbers) / len(numbers)
#example usage
numbers = [10,20,30,40,50]
result = calculate_average(numbers)
print(f"The average is:{result}")

