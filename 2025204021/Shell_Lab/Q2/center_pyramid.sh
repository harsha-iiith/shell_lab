#!/bin/bash

# Check if argument is provided and valid
if [ -z "$1" ] || [ "$1" -le 0 ]; then
    echo "Invalid input"
    exit 1
fi

n=$1

# Print pyramid
for ((i=1; i<=n; i++)); do
    # Calculate spaces needed for centering (2 per level difference)
    spaces=$((2 * (n - i)))
    
    # Print leading spaces
    for ((j=1; j<=spaces; j++)); do
        printf " "
    done
    
    # Print numbers for this row (1 to 2*i-1)
    for ((k=1; k<=2*i-1; k++)); do
        printf "%d " $k
    done
    
    # New line
    echo
done
