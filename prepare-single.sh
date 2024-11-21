#!/bin/sh

# Check if a file name is provided as an argument
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dbml_file>"
    exit 1
fi

# Get the file name from the argument
file="$1"
echo $file
# Check if the file exists
if [ -f "$file" ]; then
    echo "Processing file: $file"
    # Generate SQL for the DBML file and save it in the SQL folder
    npx dbml2sql "$file" -o "SQL/$(basename "$file" .dbml).sql"
    echo "SQL file generated for $file"
else
    echo "File does not exist."
    exit 1
fi
