#!/bin/bash
# Simple Interest Calculator using Bash Script
# Formula: SI = (P * R * T) / 100

echo "----------------------------------------"
echo "   Simple Interest Calculator"
echo "----------------------------------------"

# Taking user input
read -p "Enter Principal Amount (P): " principal
read -p "Enter Rate of Interest (R) % per year: " rate
read -p "Enter Time Period (T) in years: " time

# Validation - check if inputs are empty
if [ -z "$principal" ] || [ -z "$rate" ] || [ -z "$time" ]; then
  echo "Error: All fields are required!"
  exit 1
fi

# Calculate Simple Interest using bc for decimal calculation
simple_interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)

# Calculate Total Amount
total_amount=$(echo "scale=2; $principal + $simple_interest" | bc)

echo "----------------------------------------"
echo "Principal Amount      : $principal"
echo "Rate of Interest      : $rate %"
echo "Time Period           : $time years"
echo "----------------------------------------"
echo "Simple Interest (SI)  : $simple_interest"
echo "Total Amount          : $total_amount"
echo "----------------------------------------"
