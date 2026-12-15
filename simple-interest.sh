#!/usr/bin/env bash
set -euo pipefail

is_number() {
  [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]]
}

read -r -p "Principal amount: " principal
read -r -p "Annual rate of interest (%): " rate
read -r -p "Time period (years): " time

if ! is_number "$principal" || ! is_number "$rate" || ! is_number "$time"; then
  printf 'Please enter non-negative numbers for principal, rate, and time.\n' >&2
  exit 1
fi

awk -v principal="$principal" -v rate="$rate" -v time="$time" '
BEGIN {
  interest = principal * rate * time / 100
  total = principal + interest
  printf "Simple interest: %.2f\n", interest
  printf "Total amount: %.2f\n", total
}'
