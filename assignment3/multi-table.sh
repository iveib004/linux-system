#!/bin/sh

# check input pram > 2
if [ "$#" -ne 2 ]; then
	echo "Invalid input"
	exit 1
fi

rows="$1"
cols="$2"

# check input positive number greater then 0
case $rows in
	[1-9]|[1-9][0-9]*)
	;;*)
	echo "Input must be greater then 0"
	exit 1 ;;
esac
case $cols in
        [1-9]|[1-9][0-9]*)
	;;*)
        echo "Input must be greater then 0"
        exit 1 ;;
esac


#print 
for i in $(seq 1 $rows); do
	for j in $(seq 1 $cols); do
		echo -n "$i*$j=`expr $rows \* $cols`\t"
	done
	echo
done

exit 0
