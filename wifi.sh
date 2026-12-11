#!/bin/bash

echo "=============================="
echo "     WIFI NETWORK VIEWER"
echo "=============================="

echo ""
echo "Previously Saved WiFi Networks:"
echo ""

nmcli -t -f NAME,TYPE connection show | grep ':802-11-wireless$'

echo ""
echo "Enter WiFi Network Name:"
read WIFI

echo ""
echo "Selected WiFi Details:"
nmcli connection show "$WIFI"

echo ""
echo "WiFi details displayed successfully!"
