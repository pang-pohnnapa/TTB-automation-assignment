from simple_cipher import simpleCipher


def test_example_from_assignment():
    assert simpleCipher("VTAOG", 2) == "TRYME"


def test_wrap_around_from_a_to_z():
    assert simpleCipher("ABC", 1) == "ZAB"


def test_k_zero_returns_same_string():
    assert simpleCipher("HELLO", 0) == "HELLO"


def test_k_bigger_than_26():
    assert simpleCipher("VTAOG", 28) == "TRYME"


def test_full_rotation():
    assert simpleCipher("XYZ", 26) == "XYZ"
