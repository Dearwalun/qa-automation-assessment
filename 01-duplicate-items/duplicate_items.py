# Input Lists
list_a = [1, 2, 3, 5, 6, 8, 9]
list_b = [3,2,1,5,6,0]

# Store common items in a new list
duplicate_items = []

# Find duplicates
for item in list_a:
    if item in list_b:
        duplicate_items.append(item)

# Print the duplicate items
print(duplicate_items)