#!/bin/bash

# Go to assignment folder
cd ~/linux_assigment

# a. Create folders
mkdir -p Images Documents Others

# b. Move .txt, .md, .pdf files to Documents
mv documents/*.txt Documents/ 2>/dev/null
mv documents/*.md Documents/ 2>/dev/null
mv documents/*.pdf Documents/ 2>/dev/null

# c. Move .csv and .conf files to Others
mv documents/*.csv Others/ 2>/dev/null
mv documents/*.conf Others/ 2>/dev/null

# d. Print summary
echo "Files moved successfully!"
echo "Documents folder:"
ls Documents

echo "---------------------"

echo "Others folder:"
ls Others
