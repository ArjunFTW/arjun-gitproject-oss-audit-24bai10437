#!/bin/bash
# Author: Arjun (24BAI10437)
# This script uses 'read -p' to ask 3 interactive questions, constructs a paragraph injecting the answers, and appends it to a .txt file named after the user.

echo "================================================================================"
echo "                   Git AUDIT - MANIFESTO GENERATOR                  "
echo "================================================================================"
read -p "What is your name? " NAME
read -p "What is your favorite open-source project? " PROJECT
read -p "What do you think is the most important aspect of open-source software? " ASPECT

echo "My name is $NAME, and I believe in the power of open-source software. My favorite project is $PROJECT, and I think $ASPECT is the most important aspect of open-source software." >> "${USER}.txt"
echo "Manifesto saved to ${USER}.txt"
echo "================================================================================"