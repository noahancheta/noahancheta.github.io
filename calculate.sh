#!/bin/bash

clear

echo "===== VIEW EXPENSES ====="

if [ ! -s expenses.txt ]; then
    echo "ERROR: NO RECORDED EXPENSES"
    exit
fi

awk -F: '{ printf "Item: %-10s Amount: $%-5s Category: %s\n", $1, $2, $3 }' expenses.txt

echo
total=$(awk -F: '{sum += $2} END {print sum}' expenses.txt)

echo "Total Expenses: \$$total"