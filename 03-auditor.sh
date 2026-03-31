#!/bin/bash
# Author: Arjun (24BAI10437)
# This script defines an array of directories and dynamically appends 2 specific paths for Git.
# It loops through them, checks existence, and uses 'awk' to extract size, permissions, and owner into clean columns.

dirs=("/etc" "/var/log" "/home" "/usr/bin" "/usr/local/bin" "/usr/share/git" "/usr/lib/git-core")

echo "================================================================================"
echo "                   Git AUDIT - DIRECTORY AUDITOR                  "
echo "================================================================================"
for dir in "${dirs[@]}"; do
    if [ -d "$dir" ]; then
        echo "$dir"
        ls -l "$dir" | awk '{print $5, $1, $3}'
    else
        echo "$dir does not exist."
    fi
done
echo "================================================================================"