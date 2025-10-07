# File: name_reversal.sh
# Name: Korben Reehill
# Date: 9/28/2025
# NSSA220 - Task Automation
# Professor Griebel

#!/bin.bash
if [ $# -lt 2 ]
then
	echo 'name_reversal.sh: usage name_reversal <first_name> <last_name>'
	exit 1
fi
if [ $# -gt 2 ]
then
	echo 'Error: more than two command line arguments provided. Terminating...'
	exit 1
fi

echo "Greetings, $2, $1!"
exit 0
