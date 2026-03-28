#!/bin/bash

# Directory containing the videos (defaults to current directory if not provided)
DIR="${1:-.}"

cd "$DIR" || exit

# Loop through all .h264 files in the directory
for file in *.h264; do
    # Check if files exist to avoid processing a literal '*.h264' if empty
    if [ ! -e "$file" ]; then
        echo "No .h264 files found in $DIR."
        exit 1
    fi

    # Extract the filename without the extension
    base_name="${file%.h264}"
    
    # Output file name
    output="${base_name}.mp4"

    echo "Converting: $file -> $output"
    
    # Run ffmpeg to convert from HEVC (H.265) to standard H.264 MP4
    # The xvim N1150 raw files are sometimes tagged as h264 but actually encode hevc
    ffmpeg -f hevc -i "$file" -c:v libx264 -crf 23 "$output"

    echo "Finished: $output"
    echo "--------------------------"
done

echo "All conversions completed."
