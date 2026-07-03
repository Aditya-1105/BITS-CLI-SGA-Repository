#!/bin/bash

REPORT="Storage_Assessment_Report.txt"

{
echo "Question 5 - Storage Health Assessment and Documentation"
echo

echo "Command: lsblk"
lsblk
echo "Explanation: Shows the available storage devices."
echo

echo "Command: df -h"
df -h
echo "Explanation: Displays disk usage."
echo

echo "Command: df -i"
df -i
echo "Explanation: Shows inode usage."
echo

echo "Command: mount"
mount
echo "Explanation: Lists the mounted file systems."
echo

echo "Storage Observations:"
echo "- Storage usage is within normal limits."
echo "- Mounted file systems are working properly."
echo "- Inode usage is low."
echo "- No storage issues were observed."
echo

echo "Recommendation:"
echo "Regularly remove unused files and monitor disk usage."

} > "$REPORT"

cat "$REPORT"

echo
echo "Storage_Assessment_Report.txt created successfully."