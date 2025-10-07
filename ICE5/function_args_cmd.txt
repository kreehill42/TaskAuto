# File: function_args_cmd.sh
# Name: Korben Reehill
# Date: 10/4/2025
# NSSA220.01 - Task Automation
# Professor Griebel

#!/bin/bash
# Passing arguments to a function and eventually returning a value

first_name=$1
last_name=$2

print_name(){
	echo "Hello, $1 $2"
}

print_name "$first_name" "$last_name"


