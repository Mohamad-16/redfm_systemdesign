#!/bin/sh

# Directory containing the files
input_directory="./dbml"

# Create SQL output directory if it doesn't exist
mkdir -p "SQL"

# Loop through all files in the directory, excluding the WIP directory
for file in "$input_directory"/*; do
    if [ -f "$file" ] && [ "${file#*/WIP/}" = "$file" ]; then
        # Call the prepare-single.sh script for each valid file
        ./prepare-single.sh "$file"
    fi
done
