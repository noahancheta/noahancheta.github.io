#!/bin/bash

clear

echo "===== EXPENSE CATALOG ====="

if [ ! -s expenses.txt ]; then
    echo "ERROR: NO EXPENSES RECORDED"
    exit
fi

while true
do
    read -p "Searcg Expense Category > " category

    if [ -n "$category" ]; then
        break
    fi

    echo "ERROR: EMPTY FIELD - PLEASE TRY AGAIN"
done

if ! grep -iq ":$category$" expenses.txt; then
    echo "ERROR: NON-EXISTENT CATEGORY - $category"
    exit
fi

echo

echo "===== $category List ====="

grep -i ":$category$" expenses.txt | awk -F: '{
    printf "Item: %-10s Amount: $%-5s Category: %s\n", $1, $2, $3
}'

total=$(grep -i ":$category$" expenses.txt | awk -F: '{sum += $2} END {print sum}')

echo
echo "$category Total: \$$total"