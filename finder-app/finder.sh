#!/bin/sh
# Finder script for assignment 1 
# Author: Stuart Smith


if [ "$#" -eq 0 ] || [ "$#" -ne 2 ] 
then 
	echo "Error: wrong number of arguments inputed"
	exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]
then 
	echo "Error: File directory does not exist"
	exit 1
fi

file_count=$(find "$filesdir" -type f | wc -l)
matching_lines=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $file_count and the number of matching lines are $matching_lines"
