#!/bin/bash

clear

echo "===== ADD EXPENSE ====="

while true
do
    read -r -p "Enter Expense Name > " name || exit

    if [[ -n "$name" && "$name" != *:* ]]; then
        break
    fi

    echo "ERROR: FIELD CANNOT BE EMPTY OR CONTAIN COLONS - PLEASE TRY AGAIN"
done

while true
do
    read -r -p "Enter Expense Amount > " amount || exit

    if [[ "$amount" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
        break
    fi

    echo "ERROR: INVALID FIELD - PLEASE TRY AGAIN"
done

while true
do
    read -r -p "Enter Expense Category > " category || exit

    if [[ -n "$category" && "$category" != *:* ]]; then
        break
    fi

    echo "ERROR: FIELD CANNOT BE EMPTY OR CONTAIN COLONS - PLEASE TRY AGAIN"
done

printf '%s:%s:%s\n' "$name" "$amount" "$category" >> expenses.txt || exit 1

echo

echo "Expense Successfully Added!"
