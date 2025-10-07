# File: Lab2_Task2.sh
# Name: Korben Reehill
# Date: 10/3/25
# NSSA220.01 Task Automation
# Professor Griebel

#!/bin/bash

# command line args

# letter writer - writes the employee welcome letter
# $1 = name, $2 = username, $3 = dept_name, $4 = job title
letter_writer(){
	echo "Dear $1," >> "/home/$2/Documents/welcome.txt" # needs directory and filename as 2nd argument
	echo "Welcome to Initech Corporation! We're so happy to have you in the $3 Department as a $4. Please don't forget to complete your TPS Reports in a timely manner." >> "/home/$2/Documents/welcome.txt"
	echo "Sincerely," >> "/home/$2/Documents/welcome.txt"
	echo "Bill Lumbergh" >> "/home/$2/Documents/welcome.txt"
}

# file_system_writer - creates the directories and places the files in the new user's home directory
file_system_writer(){
	mkdir /home/"$1"/Desktop
	mkdir /home/"$1"/Documents
	mkdir /home/"$1"/Pictures
	mkdir /home/"$1"/Downloads

	touch /home/"$1"/Documents/welcome.txt
	cp /home/student/TAUTO/L2/ackbar.jpg /home/"$1"/Pictures/ackbar.jpg
}

# permission_editor - changes the owner, group, and permissions (where applicable) of each file and directory
permission_editor(){
	chmod 755 /home/"$1"/Desktop
	chmod 755 /home/"$1"/Downloads
	chmod 755 /home/"$1"/Pictures
	chmod 755 /home/"$1"/Documents

	chmod 444 /home/"$1"/Documents/welcome.txt
	chmod 644 /home/"$1"/Pictures/ackbar.jpg

}

# MAIN CODE BODY

username=""
fullname=""
dept=""
title=""
go="y"

while [[ "$go" == [Yy]* ]]
do
	read -p "Username: " username
	read -p "Full Name: " fullname
	read -p "Department: " dept
	read -p "Job Title: " title

	useradd "$username" # adds a new user to the system

	# call your functions in the order they need to be called in

	file_system_writer "$username"
	permission_editor "$username"
	letter_writer "$fullname" "$username" "$dept" "$title"

	echo "User $username added!"

	# display of directory tree
	ls -lR /home/"$username"/
	# cat the welcome file
	cat /home/"$username"/Documents/welcome.txt

	read -p "Would you like to add another user? (y/n): " go

done


