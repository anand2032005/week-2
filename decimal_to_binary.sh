#!/bin/bash

decimal_to_binary() {
    echo -n "Binary of $1 is: "
    echo "obase=2; $1" | bc
}

read -p "Enter a decimal number: " number
decimal_to_binary "$number"
