#!/usr/bin/env bash

count_files() {
    local entry count=0
    shopt -s nullglob dotglob
    for entry in ./*; do
        if [[ -f "$entry" && ! -L "$entry" ]]; then
            ((count += 1))
        fi
    done
    printf '%s\n' "$count"
}

answer=$(count_files)
echo "How many regular files are in the current directory?"
echo "Include hidden files. Exclude folders and symbolic links."

while true; do
    printf 'Your guess: '
    if ! IFS= read -r guess; then
        echo "Input closed." >&2
        exit 1
    fi
    if [[ ! $guess =~ ^[0-9]+$ ]]; then
        echo "Enter a whole number starting at zero."
        continue
    fi
    # Strip leading zeros before comparing decimal numbers.
    guess=${guess#"${guess%%[!0]*}"}
    guess=${guess:-0}
    if (( ${#guess} > ${#answer} )) || (( guess > answer )); then
        echo "Too high. Try again."
    elif (( guess < answer )); then
        echo "Too low. Try again."
    else
        echo "Congratulations! The correct count is $answer."
        break
    fi
done
