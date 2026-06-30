#!/bin/bash

# Input file
INPUT=~/linux_assigment/student_list.txt

# Main folder
MAIN=~/linux_assigment/student_submissions

# Log file
LOG=~/linux_assigment/logs/folder_creation.log

# Counters
student_count=0
group_count=0

# Array for groups
groups=()

# Check if input file exists
if [ ! -f "$INPUT" ]; then
    echo "Error: student_list.txt file not found!"
    exit 1
fi

# Create main folder
mkdir -p "$MAIN"

# Start log
echo "Folder Creation Log - $(date)" > "$LOG"

# Read file line by line
while read line
do
    # Skip empty lines
    [ -z "$line" ] && continue

    # Get group and matric
    group=$(echo "$line" | awk '{print $1}')
    matric=$(echo "$line" | awk '{print $2}')

    # Skip malformed lines
    if [ -z "$group" ] || [ -z "$matric" ]; then
        echo "Skipped invalid line: $line"
        continue
    fi

    # Replace spaces with underscores
    group=${group// /_}

    # Create group folder
    mkdir -p "$MAIN/$group"

    # Create student folder
    mkdir -p "$MAIN/$group/$matric"

    # Add log
    echo "$(date) - Created: $MAIN/$group/$matric" >> "$LOG"

    # Count students
    ((student_count++))

    # Count unique groups
    if [[ ! " ${groups[@]} " =~ " ${group} " ]]; then
        groups+=("$group")
        ((group_count++))
    fi

done < "$INPUT"

# Print summary
echo "--------------------------------"
echo "Total students processed: $student_count"
echo "Number of groups created: $group_count"
echo "Groups created:"
printf '%s\n' "${groups[@]}"

echo "--------------------------------"
echo "Log saved in: $LOG"
