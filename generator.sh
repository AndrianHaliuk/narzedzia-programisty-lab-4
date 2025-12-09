#!/bin/bash

# Stała długość hasła
LENGTH=8

# Zestaw znaków do losowania
CHARS=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789

PASSWORD=""

for ((i=0; i<LENGTH; i++)); do
    INDEX=$(( RANDOM % ${#CHARS} ))
    PASSWORD="${PASSWORD}${CHARS:$INDEX:1}"
done

echo "Generated password: $PASSWORD"
