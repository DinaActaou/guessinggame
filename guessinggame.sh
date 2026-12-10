#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
    local count
    count=$(ls -1 | wc -l)
    echo "$count"
}

function play_game {
    local target
    target=$(get_file_count)
    local guess=-1

    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while [[ $guess -ne $target ]]; do
        read -p "Enter your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid non-negative integer."
            guess=-1
            continue
        fi

        if [[ $guess -lt $target ]]; then
            echo "Your guess is too low. Try again."
        elif [[ $guess -gt $target ]]; then
            echo "Your guess is too high. Try again."
        else
            echo "Congratulations! You guessed the correct number of files ($target)!"
        fi
    done
}

play_game
