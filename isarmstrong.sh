#!/bin/bash

is_armstrong() {
    num=$1
    sum=0
    temp=$num
    len=${#num}

    while [ $temp -gt 0 ]; do
        digit=$(( temp % 10 ))
        power=1
        for (( i=0; i<$len; i++ )); do
            power=$(( power * digit ))
        done
        sum=$(( sum + power ))
        temp=$(( temp / 10 ))
    done

    if [ $sum -eq $num ]; then
        echo "$num is an Armstrong number."
    else
        echo "$num is not an Armstrong number."
    fi
}

read -p "Enter a number: " number
is_armstrong "$number"
