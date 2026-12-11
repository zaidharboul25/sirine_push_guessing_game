#!/usr/bin/env bash

# Guessing Game: guess how many regular files are in the current directory.

count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

read_guess() {
    local answer
    while true; do
        read -r -p "How many files are in the current directory? " answer
        if [[ "$answer" =~ ^[0-9]+$ ]]; then
            printf '%s\n' "$answer"
            return 0
        fi
        echo "Please enter a valid non-negative integer."
    done
}

main() {
    local actual_count
    local guess
    actual_count=$(count_files)

    echo "Welcome to the Guessing Game!"
    while true; do
        guess=$(read_guess)
        if (( guess < actual_count )); then
            echo "Too low. Try again!"
        elif (( guess > actual_count )); then
            echo "Too high. Try again!"
        else
            echo "Congratulations! You guessed the correct number of files: $actual_count."
            break
        fi
    done
}

main
