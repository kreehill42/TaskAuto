# File: Lab2_Task1.sh
# Name: Korben Reehill
# Date: 10/3/25
# NSSA220.01 Task Automation
# Professor Griebel

#!/bin/bash


# command line args
num_rands="$1"
min=${2:-1}
max=${3:-32767}

# global vars
least=32767
greatest=0
avg=0

# num_writer function
num_writer(){
	echo "$1" >> "rands_$num_rands.txt"
}

# greatest function
get_greatest(){
	if [[ $1 -ge $2 ]]; then
		greatest=$greatest
	else
		greatest=$random_num
	fi
}

# least function
get_least(){
	if [[ $1 -le $2 ]]; then
		least=$least
	else
		least=$random_num
	fi
}


# MAIN BODY OF CODE

while [[ $i -lt $num_rands ]]
do
	random_num=$(( RANDOM % max ))

	if [[ $random_num -eq 0 ]]; then
		random_num=$max
	fi

	while [[ $random_num -lt $min ]]
	do
		random_num=$(( random_num + min ))
		random_num=$(( random_num % max ))
	done

	num_writer $random_num

	get_least $least $random_num
	get_greatest $greatest $random_num

	avg=$(( avg + random_num ))
	(( i++ ))
done

avg=$( echo "scale=5; $avg / $num_rands" | bc )

#check for cmdlline arguments in print
if [[ ${#@} -eq 1 ]]; then
	echo "You requested $num_rands numbers"
else
	echo "You requested $num_rands numbers between $min and $max"
fi

echo "The smallest value generated was $least"
echo "The greatest value generated was $greatest"
echo "The average value generated was $avg"


