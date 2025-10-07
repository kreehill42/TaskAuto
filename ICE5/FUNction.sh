# File: FUNction.sh
# Name: Korben Reehill
# Date: 10/4/2025
# NSSA220.01 - Task Automation
# Professor Griebel

#!/bin/bash

print_function(){
	echo "You called print_function"
	(( var++ ))
	local local_var=1
	echo "local_var = $local_var"
}

var=1

echo "var = $var"
print_function
echo "var = $var"
echo "local_var = $local_var"

