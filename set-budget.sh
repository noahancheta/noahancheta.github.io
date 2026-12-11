#!/bin/bash

clear

echo "===== BUDGET SETUP ====="

while true
do
    read -r -p "Enter Budget Amount > " budget || exit

    if [[ "$budget" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
        break
    fi

    echo "ERROR: INVALID AMOUNT - PLEASE TRY AGAIN"
done

echo "$budget" > budget.txt || exit 1

echo

echo "Budget Successfully Saved!"
