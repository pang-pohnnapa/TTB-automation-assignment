"""Q1: Check duplicate items from list A and list B and append them to a new list."""


def find_duplicates(list_a, list_b):
    """Return items that exist in both lists, in the order of list_a, without repeats."""
    lookup = set(list_b)
    duplicates = []
    for item in list_a:
        if item in lookup and item not in duplicates:
            duplicates.append(item)
    return duplicates


if __name__ == "__main__":
    list_a = [1, 2, 3, 5, 6, 8, 9]
    list_b = [3, 2, 1, 5, 6, 0]
    result = find_duplicates(list_a, list_b)
    print(f"List A    : {list_a}")
    print(f"List B    : {list_b}")
    print(f"Duplicates: {result}")
