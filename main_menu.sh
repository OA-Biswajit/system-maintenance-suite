#!/bin/bash
# main_menu.sh - System Maintenance Menu

while true; do
    clear
    echo "===== System Maintenance Suite ====="
    echo "1. Run Backup"
    echo "2. System Update & Cleanup"
    echo "3. Check System Logs"
    echo "4. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1) ./backup.sh ;;
        2) ./update_clean.sh ;;
        3) ./log_monitor.sh ;;
        4) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid choice!";;
    esac

    read -p "Press Enter to continue..."
done
