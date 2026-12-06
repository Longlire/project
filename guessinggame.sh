#!/bin/bash

num=$(ls -1 | wc -l)

echo "How many files are in the current directory?"
read guess

function guess_game {
    while [[ $guess -ne $num ]]; do
        if [[ $num -gt $guess ]]; then
            echo "The number is greater than you entered"
        elif [[ $num -le $guess ]]; then
            echo "The number is lower than you entered"
        fi
        echo "Try again:"
        read guess
    done
    echo "Congratulations!"
}

guess_game   
