#!/bin/bash

is_prime() {
    if [ "$1" -le 1 ]; then
        echo "$1 is not a prime number."
        return
    fi

    for (( i=2; i*i<=$1; i++ )); do
        if [ $(( $1 % i )) -eq 0 ]; then
            echo "$1 is not a prime number."
            return
        fi
    done
    echo "$1 is a prime number."
}

# Get user input
read -p "Enter a number: " number

# Call the function with input
is_prime "$number"

