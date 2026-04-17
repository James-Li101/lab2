#!/bin/bash

# Compile the program
mygcc words.c -o words

# Test 1: Basic stdin input
echo "=== Test 1: Basic stdin ==="
echo "hello world" | ./words

# Test 2: Multiple words with punctuation
echo "=== Test 2: Punctuation separation ==="
echo "one,two.three!four" | ./words

# Test 3: Numbers and special characters are not words
echo "=== Test 3: Numbers ignored ==="
echo "abc123def 456 ghi" | ./words

# Test 4: Empty input
echo "=== Test 4: Empty input ==="
echo "" | ./words

# Test 5: Input with only non-letters
echo "=== Test 5: No letters ==="
echo "123 !@# 456" | ./words

# Test 6: Single file argument
echo "=== Test 6: Single file ==="
echo "the quick brown fox" > test1.txt
./words test1.txt

# Test 7: Multiple file arguments
echo "=== Test 7: Multiple files ==="
echo "jumps over" > test2.txt
echo "the lazy dog" > test3.txt
./words test2.txt test3.txt

# Test 8: Dash reads from stdin
echo "=== Test 8: Dash as stdin ==="
echo "stdin words here" | ./words test1.txt - test2.txt

# Test 9: Multiline input
echo "=== Test 9: Multiline input ==="
printf "first line\nsecond line\nthird line\n" | ./words

# Test 10: File does not exist (error case)
echo "=== Test 10: Nonexistent file ==="
./words nonexistent.txt

# Test 11: Mix of valid and invalid files
echo "=== Test 11: Mix of valid and invalid files ==="
./words test1.txt nonexistent.txt test2.txt

# Test 12: No newline at end of input
echo "=== Test 12: No trailing newline ==="
printf "no newline at end" | ./words

# Test 13: Large input
echo "=== Test 13: Large input ==="
python3 -c "print(' '.join(['word'] * 1000))" | ./words | wc -l

# Cleanup
rm -f test1.txt test2.txt test3.txt words
