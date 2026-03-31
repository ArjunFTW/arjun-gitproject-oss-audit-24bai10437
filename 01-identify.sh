#!/bin/bash
# Author: Arjun (24BAI10437)
# This script extracts Linux Distro, Kernel, Current User, Home Directory, Uptime, and Date.
# It ends with a hardcoded Open Source freedom message.

echo "================================================================================"
echo "                   Git AUDIT - SYSTEM IDENTITY                   "
echo "================================================================================"
echo "Linux Distribution: $(cat /etc/os-release | grep PRETTY_NAME | cut -d '=' -f2- | tr -d '"')"
echo "Kernel Version:     $(uname -r)"
echo "Current User:       $(whoami)"
echo "Home Directory:     $(pwd)"
echo "System Uptime:      $(uptime)"
echo "Current Date/Time:  $(date)"
echo "--------------------------------------------------------------------------------"
echo "Message: This system runs on Open Source software, providing freedom to study, change, and distribute."
echo "================================================================================"