
def simpleCipher(encrypted, k):
    decrypted = ""

    for char in encrypted:
        position = ord(char) - ord("A")
        new_position = (position - k) % 26
        decrypted += chr(new_position + ord("A"))

    return decrypted


if __name__ == "__main__":
    encrypted = "VTAOG"
    k = 2

    print(simpleCipher(encrypted, k))

    # Test cases
    assert simpleCipher("VTAOG", 2) == "TRYME"
    assert simpleCipher("ABC", 2) == "YZA"
    assert simpleCipher("HELLO", 0) == "HELLO"
    assert simpleCipher("ABC", 26) == "ABC"

    print("All test cases passed.")
