#!/bin/bash

# Ask the user for the directory
read -r -p "Enter the directory path to organise: " target_dir

# Check whether the directory exists
if [[ ! -d "$target_dir" ]]; then
    echo "Error: Directory does not exist."
    exit 1
fi

# Ask for confirmation
read -r -p "Are you sure you want to organise this directory? (yes/no): " answer

case "${answer,,}" in
    yes|y)
        echo "Starting file organisation..."
        ;;
    *)
        echo "Organisation cancelled."
        exit 0
        ;;
esac

# Create category directories
mkdir -p "$target_dir/Images"
mkdir -p "$target_dir/Documents"
mkdir -p "$target_dir/Videos"
mkdir -p "$target_dir/Audio"
mkdir -p "$target_dir/Datasets"
mkdir -p "$target_dir/Scripts"
mkdir -p "$target_dir/Archives"
mkdir -p "$target_dir/Others"

# Set counters
organised=0
skipped=0

# Create log file beside the script
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
log_file="$script_dir/file_organizer.log"

# Record the date and start of execution
echo "Organisation started: $(date)" >> "$log_file"
echo "Directory: $target_dir" >> "$log_file"

# Include hidden files and avoid errors if there are no files
shopt -s nullglob dotglob

# Loop through files in the selected directory
for file in "$target_dir"/*; do

    # Ignore folders
    if [[ ! -f "$file" ]]; then
        continue
    fi

    # Get the filename
    filename="${file##*/}"

    # Extract the file extension
    if [[ "$filename" == *.* && "$filename" != .* ]]; then
        extension="${filename##*.}"
        extension="${extension,,}"
    else
        extension=""
    fi

    # Identify the category
    case "$extension" in
        jpg|jpeg|png|gif)
            category="Images"
            ;;
        pdf|docx|txt|pptx)
            category="Documents"
            ;;
        mp4|avi|mkv)
            category="Videos"
            ;;
        mp3|wav|aac)
            category="Audio"
            ;;
        csv|json|xlsx)
            category="Datasets"
            ;;
        py|sh|js)
            category="Scripts"
            ;;
        zip|tar|gz)
            category="Archives"
            ;;
        *)
            category="Others"
            ;;
    esac

    # Set the destination
    destination="$target_dir/$category/$filename"

    # Prevent overwriting existing files
    if [[ -e "$destination" ]]; then
        echo "Skipped: $filename already exists."
        echo "[$(date)] Skipped: $filename already exists." >> "$log_file"
        ((skipped++))
        continue
    fi

    # Move the file
    if mv -- "$file" "$destination"; then
        echo "Moved $filename to $category"
        echo "[$(date)] Moved $filename to $category" >> "$log_file"
        ((organised++))
    else
        echo "Failed to move: $filename"
        echo "[$(date)] Failed: $filename" >> "$log_file"
        ((skipped++))
    fi

done

# Display the organised directory
echo
echo "Organised directory structure:"
if command -v tree >/dev/null 2>&1; then
    tree "$target_dir"
else
    ls -R "$target_dir"
fi

# Display totals
echo
echo "Files successfully organised: $organised"
echo "Files skipped: $skipped"

# Record completion
echo "[$(date)] Completed. Organised: $organised, Skipped: $skipped" >> "$log_file"

echo "File organisation completed!"
