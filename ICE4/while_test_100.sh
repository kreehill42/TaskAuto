# File while_test_100.sh
# Name: Korben Reehill
# Date: 9/28/25
# NSSA220 - Task Automation
# Professor Griebel

#!/bin/bash
# A while loop that generates random numbers

i=1
a=101

while [ $a -gt 100 ]
do
	a=$RANDOM
	echo "Random number $i: $a"
	(( i++ ))
done

echo "It took $i attempts to generate a number less than 100"
exit 0

