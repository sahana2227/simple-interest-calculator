#!/bin/bash

# Simple Interest Calculator
# Formula: Simple Interest = (Principal x Rate x Time) / 100

echo "=== Simple Interest Calculator ==="

# Take input from the user
read -p "Enter the principal amount: " principal
read -p "Enter the rate of interest (% per year): " rate
read -p "Enter the time period (in years): " time

# Check that all inputs are valid positive numbers
for value in "$principal" "$rate" "$time"; do
  if ! [[ "$value" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "Error: please enter valid positive numbers only."
    exit 1
  fi
done

# Calculate simple interest and total amount
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total=$(awk -v p="$principal" -v i="$interest" 'BEGIN { printf "%.2f", p + i }')

# Display the result
echo "-----------------------------------"
echo "Principal      : $principal"
echo "Rate           : $rate %"
echo "Time           : $time years"
echo "Simple Interest: $interest"
echo "Total Amount   : $total"
echo "-----------------------------------"
