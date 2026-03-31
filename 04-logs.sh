#!/bin/bash
# Author: Arjun (24BAI10437)
# This script accepts a target log file as $1 and a keyword as $2.
# It uses a 'while read' loop to count occurrences of the keyword, then uses 'tail' to print the last 5 matches.
# Suggested log path for Git: /var/log/syslog

echo "================================================================================"
echo "                   Git AUDIT - LOG FILE ANALYZER                  "
echo "================================================================================"
COUNT=0
while read -r line; do
    if [[ "$line" == *"$2"* ]]; then
        ((COUNT++))
    fi
done < "$1"
echo "Found $COUNT occurrences of '$2' in $1."

tail -n 5 "$1" | grep "$2"
echo "================================================================================"