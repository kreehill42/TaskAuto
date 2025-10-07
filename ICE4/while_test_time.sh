# File while_test_time.sh
# Name: Korben Reehill
# Date: 9/28/25
# NSSA220 - Task Automation
# Professor Griebel

#!/bin/bash

i=0
SECONDS=0
while [ $SECONDS -lt 1 ]
do
	a=$RANDOM
	(( i++ ))
done
echo "This script generated $i numbers in one second."

exit 0
