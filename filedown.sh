#!/bin/bash

echo "=============================="
echo "     SIMPLE FILE DOWNLOADER"
echo "=============================="

echo ""
echo "Enter file URL:"
read URL

echo ""
echo "Downloading file..."

wget "$URL"

if [ $? -eq 0 ]; then
    echo "File downloaded successfully!"
else
    echo "Download failed!"
fi

echo "Download process completed."
