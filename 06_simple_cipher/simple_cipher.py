"""Q6: Decrypt a string on the A-Z alphabet wheel by moving k letters counter-clockwise."""


def simpleCipher(encrypted, k):
    """Replace each letter with the k-th letter before it on the wheel (Z wraps to A)."""
    shift = k % 26
    decrypted = []
    for char in encrypted:
        position = ord(char) - ord("A")
        decrypted.append(chr((position - shift) % 26 + ord("A")))
    return "".join(decrypted)


if __name__ == "__main__":
    print(simpleCipher("VTAOG", 2))  # TRYME
