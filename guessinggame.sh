#!/usr/bin/env bash
# File: guessinggame.sh

# --- FUNCTIONS --------------------------------------------------

count_files() {
    echo $(ls -1 | wc -l)
}

give_hint() {
    local guess=$1
    local actual=$2

    if [[ $guess -lt $actual ]]; then
        echo "Too low — try a larger number."
    else
        echo "Too high — try a smaller number."
    fi
}

# --- MAIN PROGRAM -----------------------------------------------
actual_count=$(count_files)
user_guess=-1

echo "Welcome to the guessing game!"
echo "How many files are currently in this directory?"

while [[ $user_guess -ne $actual_count ]]
do
    read -p "Enter your guess: " user_guess

    if ! [[ $user_guess =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi

    if [[ $user_guess -eq $actual_count ]]; then
        echo "Correct! There are exactly $actual_count files here."
        echo "Good job!"
    else
        give_hint "$user_guess" "$actual_count"
    fi
done
