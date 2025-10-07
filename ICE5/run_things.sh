# File: run_things.sh
# Name: Korben Reehill
# Date: 10/4/2025
# NSSA220.01 - Task Automation
# Professor Griebel

#!/bin/bash


echo "run_things.sh: Starting hello instance 1"
./hello 1 10 &

echo "run_things.sh: Starting hello instance 2"
./hello 2 10 &

echo "run_things.sh: Script complete"
