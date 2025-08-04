#!/bin/bash

is_palindrome() {
    original=$1
    reversed=0
    num=$1

    while [ $num -gt 0 ]; do
        digit=$(( num % 10 ))
        reversed=$(( reversed * 10 + digit ))
        num=$(( num / 10 ))
    done

    if [ $original -eq $reversed ]; then
        echo "$original is a palindrome."
    else
        echo "$original is not a palindrome."
    fi
}

read -p "Enter a number: " number
is_palindrome "$number"
