#!/bin/bash

echo "===== MY REMINDER APP ====="

read -p "Enter reminder message: " MSG
read -p "Enter time in seconds: " SEC

if [[ "$SEC" =~ ^[0-9]+$ ]]; then

    echo "Reminder is scheduled!"
    echo "Please wait..."

    sleep "$SEC"

    echo ""
    echo "===== REMINDER ALERT ====="
    echo "Message: $MSG"
    echo "Date: $(date +%d-%m-%Y)"
    echo "Time: $(date +%H:%M:%S)"

else
    echo "Invalid time! Enter numbers only."
fi
