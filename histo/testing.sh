#!/bin/bash

# Compile
mygcc histo.c -o histo

# Test 1: Basic input within single bin size
echo "=== Test 1: Basic input within range ==="
echo "3 -4 5 1 7 0 8 0 15 12 3 5 3 3 3 3 3" | ./histo

# Test 2: Input that causes one doubling
echo "=== Test 2: One doubling ==="
echo "3 5 1 7 0 8 0 15 12 3 5 18 19 20 30 7 12" | ./histo

# Test 3: Input that causes multiple doublings
echo "=== Test 3: Multiple doublings ==="
echo "150" | ./histo

# Test 4: Input that causes immediate large doubling
echo "=== Test 4: Large jump ==="
echo "1 2 3 1000" | ./histo

# Test 5: All zeros
echo "=== Test 5: All zeros ==="
echo "0 0 0 0 0" | ./histo

# Test 6: Negative numbers ignored
echo "=== Test 6: Negative numbers ignored ==="
echo "-1 -5 -100 3 5" | ./histo

# Test 7: Using bash range syntax
echo "=== Test 7: Range 1-16 with 150 ==="
echo {1..16} 150 | ./histo

# Test 8: Single number
echo "=== Test 8: Single number ==="
echo "7" | ./histo

# Test 9: Empty input
echo "=== Test 9: Empty input ==="
echo "" | ./histo

# Test 10: Numbers from file
echo "=== Test 10: Input from file ==="
echo "10 20 30 40 50 60 70 80" > test_input.txt
./histo < test_input.txt

# Test 11: Large dataset using pipe
echo "=== Test 11: Large dataset ==="
echo {1..100} | ./histo

# Test 12: All same number
echo "=== Test 12: All same number ==="
echo "5 5 5 5 5 5 5 5 5 5" | ./histo

# Cleanup
rm -f histo test_input.txt
