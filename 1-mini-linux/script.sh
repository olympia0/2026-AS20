#!/bin/bash

# Script: Linux System Information
# Description: Automated system information collection
# Author: Olle
# Course: Applied Script
# Version: 1.1
# Last updated: 2026-12-21


BANNER='\033[0;34m'
HEADING='\033[0;35m'
SUBHEADING='\033[0;36m'
RESET='\033[0m'

# Disable colors when output is redirected

if [ ! -t 1 ]; then
    BANNER=''
    HEADING=''
    SUBHEADING=''
    RESET=''
fi

# BANNER

echo -e "${BANNER}=========================================="
echo "           LINUX SYSTEM INFORMATION"
echo -e "==========================================${RESET}"
echo ""

echo "User: $USER"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# 1. USER INFORMATION

echo -e "${HEADING}[+] USER INFORMATION${RESET}"
echo ""

echo -e "${SUBHEADING}Current user:${RESET}"
echo "$USER"
echo ""

echo -e "${SUBHEADING}Users with shell:${RESET}"
cat /etc/passwd | grep "sh$"
echo ""

echo -e "${SUBHEADING}User ID and groups:${RESET}"
id
echo ""

# 2. SYSTEM INFORMATION

echo -e "${HEADING}[+] SYSTEM INFORMATION${RESET}"
echo ""

echo -e "${SUBHEADING}Kernel and architecture:${RESET}"
uname -a
echo ""

echo -e "${SUBHEADING}Operating system:${RESET}"

if [ -r /etc/os-release ]; then
    grep "PRETTY_NAME" /etc/os-release
elif [ -r /etc/lsb-release ]; then
    cat /etc/lsb-release
else
    echo "[WARNING] OS information is unavailable." >&2
fi

echo ""

echo -e "${SUBHEADING}System uptime:${RESET}"
uptime
echo ""



# 3. HARDWARE INFORMATION

echo -e "${HEADING}[+] HARDWARE INFORMATION${RESET}"
echo ""

echo -e "${SUBHEADING}CPU information:${RESET}"

if command -v lscpu >/dev/null 2>&1; then
    lscpu
elif [ -r /proc/cpuinfo ]; then
    cat /proc/cpuinfo
else
    echo "[WARNING] CPU information is unavailable." >&2
fi


echo ""

echo -e "${SUBHEADING}RAM information:${RESET}"

if ! free -h 2>/dev/null; then
    free -m
fi

echo ""

echo -e "${SUBHEADING}Disk usage:${RESET}"
df -h
echo ""

# 4. NETWORK INFORMATION:

echo -e "${HEADING}[+] NETWORK INFORMATION${RESET}"
echo ""

echo -e "${SUBHEADING}Network interfaces and IP addresses:${RESET}"
ip addr
echo ""
echo -e "${SUBHEADING}Routing table:${RESET}"
ip route
echo ""

echo -e "${SUBHEADING}Listening ports:${RESET}"

if command -v ss >/dev/null 2>&1; then
    ss -tuln
elif command -v netstat >/dev/null 2>&1; then
    netstat -tuln
else
    echo "[WARNING] Network socket information is unavailable." >&2
fi

echo ""
