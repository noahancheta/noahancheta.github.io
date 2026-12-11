#!/bin/bash

clear

echo "===== EXPENSE CATALOG ====="

if [ ! -s expenses.txt ]; then
    echo "ERROR: NO EXPENSES RECORDED"
    exit
fi

while true
do
    read -r -p "Search Expense Category > " category || exit

    if [ -n "$category" ]; then
        break
    fi

    echo "ERROR: EMPTY FIELD - PLEASE TRY AGAIN"
done

matches=$(CATEGORY="$category" awk -F: '("x" tolower($3)) == ("x" tolower(ENVIRON["CATEGORY"]))' expenses.txt) || exit 1

if [ -z "$matches" ]; then
    echo "ERROR: NON-EXISTENT CATEGORY - $category"
    exit
fi

echo

echo "===== $category List ====="

printf '%s\n' "$matches" | awk -F: '{
    printf "Item: %-10s Amount: $%-5s Category: %s\n", $1, $2, $3
}'

total=$(printf '%s\n' "$matches" | awk -F: '{sum += $2} END {print sum}')

echo
echo "$category Total: \$$total"
