#!/bin/bash

REPORT="Link_Analysis_Report.txt"

rm -f original.txt hardlink.txt symlink.txt

echo "Linux Link Analysis" > original.txt

ln original.txt hardlink.txt
ln -s original.txt symlink.txt

{
echo "Question 3 - File System and Link Analysis"
echo

echo "Command: ls -li original.txt hardlink.txt symlink.txt"
ls -li original.txt hardlink.txt symlink.txt
echo "Explanation: Shows inode numbers of the files."
echo

echo "Command: stat original.txt hardlink.txt symlink.txt"
stat original.txt hardlink.txt symlink.txt
echo "Explanation: Displays file metadata."
echo

echo "Command: rm original.txt"
rm original.txt
echo "Explanation: Deleted the original file."
echo

echo "Command: ls -li hardlink.txt symlink.txt"
ls -li hardlink.txt symlink.txt
echo "Explanation: Hard link still works while symbolic link becomes broken."
echo

echo "Command: cat hardlink.txt"
cat hardlink.txt
echo "Explanation: Hard link still contains the file data."
echo

echo "Command: cat symlink.txt"
cat symlink.txt 2>/dev/null || echo "Broken symbolic link"
echo "Explanation: Symbolic link no longer points to a valid file."
echo

echo "Summary:"
echo "- Hard link shares the same inode as the original file."
echo "- Symbolic link stores only the file path."
echo "- Deleting the original file does not affect the hard link."
echo "- The symbolic link becomes broken after deletion."

} > "$REPORT"

cat "$REPORT"

echo
echo "Link_Analysis_Report.txt created successfully."