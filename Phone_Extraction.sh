#!/bin/bash

if [ $# -lt 1 ]; then
        echo "Usage: $0 <input_file>"
        exit 1
fi

INPUT_FILE="$1" 
OUTPUT_FILE="extracted_us_phones.txt"

if [ ! -f "$INPUT_FILE" ]; then
        echo "Error: '$INPUT_FILE' not found!"
        exit 1
fi

REGEX='\b\d?\(?\s?(\d{3})\-?\s?\)?\d{3}\-?\s?\d{4}\b'

grep -P -o "$REGEX" "$INPUT_FILE" | sort -u > "$OUTPUT_FILE"

COUNT=$(wc -l < "$OUTPUT_FILE")

echo "There are $COUNT unique numbers extracted into $OUTPUT_FILE"
