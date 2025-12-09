#!/bin/bash

generate_password() {

    # Stała długość hasła
    LENGTH=$1

    # Zestaw znaków do losowania
    CHARS=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789

    PASSWORD=""

    for ((i=0; i<LENGTH; i++)); do
        INDEX=$(( RANDOM % ${#CHARS} ))
        PASSWORD="${PASSWORD}${CHARS:$INDEX:1}"
    done

    echo "Generated password: $PASSWORD"
}

generate_password 16
