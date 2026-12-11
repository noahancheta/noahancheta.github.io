#!/bin/bash

clear

echo "===== DELETE EXPENSE ====="

if [ ! -s expenses.txt ]; then
    echo "ERROR: NO RECORDED EXPENSES"
    exit
fi

awk -F: '{ printf "Item: %-10s Amount: $%-5s Category: %s\n", $1, $2, $3 }' expenses.txt

echo

read -r -p "Enter Expense Name > " name || exit

echo

if [ -z "$name" ]; then
    echo "ERROR: EMPTY FIELD - PLEASE TRY AGAIN"
    exit
fi

if cut -d: -f1 expenses.txt | grep -Fxq -- "$name"; then
    temp=$(mktemp ./expenses.XXXXXX) || exit 1

    if EXPENSE_NAME="$name" awk -F: '("x" $1) != ("x" ENVIRON["EXPENSE_NAME"])' expenses.txt > "$temp" && mv "$temp" expenses.txt; then
        echo "Expense Successfully Deleted!"
    else
        rm -f "$temp"
        echo "ERROR: UNABLE TO DELETE EXPENSE"
    fi
else
    echo "ERROR: EXPENSE NOT FOUND - PLEASE TRY AGAIN"
fi
