#!/bin/sh



if [ "$#" -eq 0 ] || [ "$#" -ne 2 ] 
then 
	echo "Error: wrong number of arguments inputed"
	exit 1
fi 

writefile=$1
writestr=$2	

dir=$(dirname "$writefile")
mkdir -p "$dir"
	
if [ $? -ne 0 ]
then 
	echo "Error: File could not be created"
	exit 1
	
else 
	echo "File was created successfully"
fi
	
echo "$writestr" >  "$writefile"



