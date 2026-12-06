#!/bin/bash

clear

echo "===== DELETE EXPENSE ====="

awk -F: '{ printf "Item: %-10s Amount: $%-5s Category: %s\n", $1, $2, $3 }' expenses.txt

echo

read -p "Enter Expense Name > " name

echo

if grep -q "$name:" expenses.txt; then
    grep -v "^$name:" expenses.txt > temp.txt
    mv temp.txt expenses.txt
    echo "Expense Successfully Deleted!"
else
    echo "ERROR: EXPENSE NOT FOUND - PLEASE TRY AGAIN"
fi