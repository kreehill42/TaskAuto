# File: ex01.sh
# Name: Korben Reehill
# NSSA220.01 - Task Automation
# Professor Griebel


#!/bin/bash


# Without modifying the original file, replace all commas with spaces, remove the top line, and write the result to TeddyStats.txt

sed '1d; s/,/ /g' TeddyBallgame.csv | tee TeddyStats.txt

# Line-by-line Variables
gp=0
hrs=0
rbi=0

# Totaling Variables

thrs=0
trbi=0

# Loop Tracking
term=0 # terminator boolean value
sp=0 # seasons processed
bs=0 # "big seasons", ones with more than 140 games

# stats_check function
	# takes accumulated HR & RBI stats, checks if thrs>500 and trbis>1500
	# sets term to 1 if true
stats_check(){
	if[[ $1 -gt 500 && $2 -gt 1500 ]] # if total home runs > 500 and total rbis > 1500
	then 
		term=1 # set the terminating flag to true -- the conditions for ending the program have been met
	fi
}

# Loop through each line in TeddyStats.txt

while read -r line; do # while lines are available

	# Extract "Games Played", "Home Runs (HR)", and "Runs Batted In (RBI)" fields for the current season and store them in separate vars
	gp=$( awk '3 {print $3}' line ) # should assign value of 3rd field of the line (space delimited) to gp
	hrs=$( awk '4 {print $4}' line ) # same as above but for fourth field and hrs
	rbi=$( awk '5 {print $5}' line ) # same as above but for fifth field and rbi

	# Continuously accumulate the total HR and RBI stats from the file
	thrs=$( thrs + hrs ) # adds to the total home runs
	trbi=$( trbi + rbi ) # adds to the total rbis

	# Count the number of seasons processed and how many seasons Teddy Played more than 140 games as part of this loop before exiting
	if[[ $gp -gt 140 ]]  # if this season contains more than 140 games played
	then
		(( bs++ )) # increment "big seasons"
	fi

	(( sp++  )) # increment seasons scanned

	# Invoke a func named "stats_check" which takes accum. HR & RBI stats. Should check if surpassed 500HRs & 1500RBIs
	# if both met, set a flag or var to signal the loop to terminate and stop processing further records.

	stats_check "$thrs" "$trbis" # provides total home runs and total rbis to check for program termination condition
	if[[ $term -eq 1 ]] # if terminating condition has been met
	then
		break # exit the loop
	fi

done < TeddyStats.txt # read lines from TeddyStats.txt

# Output seasons processed, seasons with more than 140 games, and accumulated HRs and RBIs
echo "-----------Results of parsing TeddyStats.txt----------"
echo "Total Seasons Processed: $sp"
echo "Seasons with more than 140 games: $bs"
echo "Total HRs: $thrs"
echo "Total RBIs: $trbi"


