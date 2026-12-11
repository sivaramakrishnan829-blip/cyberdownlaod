#!/bin/bash

echo "===== FILE ENCRYPTOR ====="

echo "Enter file name:"
read FILE

if [ ! -f "$FILE" ]; then
    echo "File not found!"
    exit 1
fi

echo "1. Encrypt"
echo "2. Decrypt"
echo "Enter your choice:"
read CHOICE

if [ "$CHOICE" -eq 1 ]; then

    openssl enc -aes-256-cbc -salt -pbkdf2 -in "$FILE" -out "$FILE.enc"

    echo "File encrypted successfully!"

elif [ "$CHOICE" -eq 2 ]; then

    openssl enc -d -aes-256-cbc -pbkdf2 -in "$FILE" -out "${FILE%.enc}"

    echo "File decrypted successfully!"

else
    echo "Invalid choice!"
fi
