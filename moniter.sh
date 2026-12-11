#!/bin/bash

while true
do
    clear

    echo "================================"
    echo "       SYSTEM MONITOR"
    echo "================================"

    echo ""
    echo "CPU Usage:"
    top -bn1 | grep "Cpu(s)"

    echo ""
    echo "RAM Usage:"
    free -h

    echo ""
    echo "Disk Usage:"
    df -h /

    echo ""
    echo "Top 5 Memory Using Processes:"
    ps aux --sort=-%mem | head -n 6

    echo ""
    echo "Refreshing every 5 seconds..."
    
    sleep 5
done
