#!/bin/bash

function usage {
	echo "Usage: $0 <file1> <file2>"
	echo " Swap the contents of file1 and file2"
	exit 1
}
if [ $# -ne 2 ]; then
	usage
fi

if [ ! -f "$1" ]; then
	echo "Error: '$1' is not a valid file."
	usage
fi
if [ ! -f "$2" ]; then
	echo "Error: '$2' is not a valid file."
	usage
fi

tmpfile=`mktemp`
cp $1 $tmpfile
cp $2 $1
mv $tmpfile $2
