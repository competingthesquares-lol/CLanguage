#!/bin/bash
SOURCE_FILE=$1
OUTPUT_NAME=${2:-a.out} # Use the second argument or default to 'a.out'

if [ -z "$SOURCE_FILE" ]; then
    echo "Usage: ./crun.sh <source_file.c> [output_name]"
    exit 1
fi

echo "Compiling $SOURCE_FILE into $OUTPUT_NAME..."
gcc -S -O3 "$SOURCE_FILE" -o "$OUTPUT_NAME.s" 
as "$OUTPUT_NAME.s" -o "$OUTPUT_NAME.o"
gcc "$OUTPUT_NAME.o" -o "$OUTPUT_NAME"

if [ $? -eq 0 ]; then
    echo "Compilation successful. Running $OUTPUT_NAME..."
    ./"$OUTPUT_NAME"
else
    echo "Compilation failed."
fi

