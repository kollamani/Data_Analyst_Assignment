def convert_minutes(total_minutes):
    # // is floor division (gets the hours)
    hours = total_minutes // 60
    # % is modulo (gets the remaining minutes)
    minutes = total_minutes % 60
    
    return f"{hours} hrs {minutes} minutes"

# Testing the logic with the example from the assignment
input_val = 130
print(f"Input: {input_val} -> Output: {convert_minutes(input_val)}")

# Test with a smaller value
print(f"Input: 45 -> Output: {convert_minutes(45)}")