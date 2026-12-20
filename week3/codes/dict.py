# Create a dictionary to store the following employee information:
# ● Employee ID
# ● Employee Name
# ● Department
# ● Salary

employees={
    "Employee_ID": 101,
    "Employee_Name": "Ram Pandey",
    "Department": "IT",
    "Salary" : 250000
}
print("\nEmployee Details:\n")
for key, value in employees.items():
    print(key, ":", value)

    