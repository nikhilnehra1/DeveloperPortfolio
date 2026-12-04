#!/bin/bash
# Author: Nikhil Nehra
# System Information Report

echo "======================================"
echo "Name: Nikhil Nehra"
echo "Roll Number: REPLACE_WITH_YOUR_ROLL_NUMBER"
echo "Date: $(date)"
echo "======================================"

echo ""
echo "CPU INFORMATION"
lscpu | grep -E 'Model name|^CPU\(s\):' | head -2

echo ""
echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {print "Total Memory: "$2"\nUsed Memory: "$3}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
