#!/bin/bash
# Author: Arjun (24BAI10437)
# This script uses OS-detection to define the correct package name for Git.
# It checks installation status and extracts the exact version.
# It includes a case statement printing philosophy notes for 4 FOSS tools (including Git).

echo "================================================================================"
echo "                   Git AUDIT - PACKAGE INSPECTOR                "
echo "================================================================================"
if [ -f "/etc/debian_version" ]; then
    PACKAGE_MANAGER="apt"
    PACKAGE_NAME="git"
elif [ -f "/etc/redhat-release" ]; then
    PACKAGE_MANAGER="yum"
    PACKAGE_NAME="git"
else
    echo "Unsupported Linux distribution."
    exit 1
fi

if $PACKAGE_MANAGER list --installed | grep -q $PACKAGE_NAME; then
    echo "Status: $PACKAGE_NAME is INSTALLED on this system."
    VERSION=$($PACKAGE_MANAGER show $PACKAGE_NAME | grep Version | cut -d ' ' -f2)
    echo "Version: $VERSION"
else
    echo "Status: $PACKAGE_NAME is NOT installed on this system."
fi

echo "--------------------------------------------------------------------------------"
echo "FOSS Philosophy Notes:"

case "$PACKAGE_NAME" in
    git)
        echo " - Git: Git is a free and open source distributed version control system."
        echo " - Linux: Linux is a free and open-source operating system."
        echo " - Vim: Vim is a free and open-source text editor."
        echo " - Firefox: Firefox is a free and open-source web browser."
        ;;
    *)
        echo "No notes available for this package."
        ;;
esac
echo "================================================================================"