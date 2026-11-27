from find_duplicates import find_duplicates


def test_given_lists():
    assert find_duplicates([1, 2, 3, 5, 6, 8, 9], [3, 2, 1, 5, 6, 0]) == [1, 2, 3, 5, 6]


def test_no_duplicates():
    assert find_duplicates([1, 2], [3, 4]) == []


def test_empty_list():
    assert find_duplicates([], [1, 2]) == []


def test_repeated_items_are_added_once():
    assert find_duplicates([1, 1, 2, 2], [2, 1]) == [1, 2]
