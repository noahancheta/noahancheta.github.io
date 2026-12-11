
#!/bin/bash

show_menu() {
    echo
    echo "     2026 Edelweiss"
    echo "===== SIMPLE EXPENSE TRACKER ====="
    echo
    echo "[1] Add Expense"
    echo "[2] Delete Expense"
    echo "[3] Expense Catalog"
    echo "[4] View Expenses"
    echo "[5] Budget Setup"
    echo "[6] View Budget"
    echo "[0] Exit"
    echo
}

if [[ $# -gt 0 ]]; then
    if [[ $# -eq 1 && "$1" == "--help" ]]; then
        echo "Usage: ./main.sh [--help]"
        show_menu
        exit 0
    else
        echo "ERROR: INVALID ARGUMENT"
        echo "Usage: ./main.sh [--help]"
        exit 1
    fi
fi

clear

touch expenses.txt || exit 1

touch budget.txt || exit 1

while true
do
    show_menu

    read -r -p "Enter Valid Number > " choice || exit

    case $choice in
        1) ./add-expense.sh ;;
        2) ./delete-expense.sh ;;
        3) ./categorize.sh ;;
        4) ./calculate.sh ;;
        5) ./set-budget.sh ;;
        6) ./view-budget.sh ;;
        0) exit ;;
        *) echo "ERROR: INVALID NUMBER - PLEASE TRY AGAIN" ;;
    esac
done
