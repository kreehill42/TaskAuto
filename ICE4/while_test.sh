# File while_test.sh
# Name: Korben Reehill
# Date: 9/28/25
# NSSA220 - Task Automation
# Professor Griebel

#!/bin/bash
# A while loop that generates random numbers

i=0
while [ $i -lt 10 ]
do
	echo "Random number $i: $RANDOM"
	(( i++ ))
done
exit 0
