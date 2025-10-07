# File: name_reversal_nested.sh
# Name: Korben Reehill
# Date: 9/28/2025
# NSSA220 - Task Automation
# Professor Griebel

#!/bin/bash
if [ $# -ne 2 ]
then
	echo 'name_reversal.sh: usage name-reversal <first_name> <last_name>'
	
	if [ $# -lt 2 ]
	then
		echo 'you did not provide enough arguments'
	else
		echo 'you provided too many arguments'
	fi

	exit 1
elif [ ${#2} -gt 10 ]
then
	echo "You have a really long last name, $2 $1! Now it's your first name."
else
	echo "Greetings, $2 $1!"
fi
