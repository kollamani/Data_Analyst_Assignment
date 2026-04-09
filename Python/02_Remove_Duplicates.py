def remove_duplicates(input_string):
    result = ""
    # Loop through each character in the string
    for char in input_string:
        # If the character is not already in our result string, add it
        if char not in result:
            result += char
    return result

# Testing with the example
test_string = "platinumrx"
print(f"Original: {test_string} -> Cleaned: {remove_duplicates(test_string)}")