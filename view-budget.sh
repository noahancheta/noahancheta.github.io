#!/bin/bash

clear

if [ -s budget.txt ]; then
    budget=$(cat budget.txt)
else
    budget=0
fi

if [ -s expenses.txt ]; then
    total=$(awk -F: '{sum += $2} END {print sum}' expenses.txt)
else
    total=0
fi

remaining=$(awk -v b="$budget" -v t="$total" 'BEGIN {print b - t}')

echo "===== Budget Summary ====="

echo "Budget: \$$budget"

echo "Total Expenses: \$$total"

echo "Remaining Budget: \$$remaining"

echo

if awk -v r="$remaining" 'BEGIN {exit !(r < 0)}'; then
    echo "WARNING: BUDGET EXCEEDED"
fi
