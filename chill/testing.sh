#!/bin/bash
# testing.sh - test cases for chill.c
# Run with: bash -v testing.sh >& testing.out

# zero arguments: should print the full table
./chill

# one argument (integer)
./chill 32

# one argument (floating-point)
./chill 32.5

# two arguments (integer temp, integer wind)
./chill 32 10

# two arguments (floating-point both)
./chill 32.5 10.5

# lowest valid temperature in the table range
./chill -10

# wind at exact minimum allowed value
./chill 10 0.5

# temp just under the upper limit (49.9)
./chill 49.9

# temp exactly at upper limit (50): should error, exit non-zero
./chill 50
echo "Exit status: $?"

# temp too high: should error, exit non-zero
./chill 55
echo "Exit status: $?"

# temp too low (at boundary -99): should error, exit non-zero
./chill -99
echo "Exit status: $?"

# temp too low (below -99): should error, exit non-zero
./chill -100
echo "Exit status: $?"

# wind exactly 0: should error, exit non-zero
./chill 10 0
echo "Exit status: $?"

# negative wind: should error, exit non-zero
./chill 10 -5
echo "Exit status: $?"

# too many arguments: should print usage, exit non-zero
./chill 10 5 extra
echo "Exit status: $?"

# verify successful runs exit with status 0
./chill 32.5 10
echo "Exit status: $?"
