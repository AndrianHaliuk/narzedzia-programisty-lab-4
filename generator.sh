#!/bin/bash

generate_password() {

    LENGTH=8
    COUNT=1
    VERBOSE=false
    OUTPUT=""
    
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --length)
                LENGTH=$2
                shift 2
                ;;
            --count)
                COUNT=$2
                shift 2
                ;;
            --verbose)
                VERBOSE=true
                shift
                ;;
            --output)
                OUTPUT="$2"
                shift 2
                ;;
            *)
                echo "Nieznana flaga: $1"
                exit 1
                ;;
        esac
    done
    
    if $VERBOSE; then
        echo "Tryb verbose wlaczony"
    fi

    # Zestaw znaków do losowania
    CHARS=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789

    for ((i=0; i<COUNT; i++)); do
        PASSWORD=""
        if $VERBOSE; then 
            echo "generuje haslo numer $((i+1))"
        fi
        for ((j=0; j<LENGTH; j++)); do
            INDEX=$(( RANDOM % ${#CHARS} ))
            PASSWORD="${PASSWORD}${CHARS:$INDEX:1}"
        done
        
        echo "Generated password: $PASSWORD"
        
        if [[ -n "$OUTPUT" ]]; then
            echo $PASSWORD >> "$OUTPUT"
            if $VERBOSE; then 
                echo "haslo numer $((i+1)) przekazano do pliku "$OUTPUT""
            fi
        fi
   done
}

generate_password "$@"
