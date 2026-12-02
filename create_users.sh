#!/bin/bash

# This script creates multiple users based on an array of usernames.

# Username array
usernames=("user1" "user2" "user3")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo useradd -m "$username"
done
echo "Successfully created users"
#create directories for users
sudo mkdir -p /home/user1/homework /home/user1/projects
sudo mkdir -p  /home/user2/homework /home/user2/projects
sudo mkdir -p /home/user3/homework /home/user3/projects
echo "diretoryes created"
#Create homework1 in user1's directory
echo "my answers" | sudo tee /home/user1/homework/homework1
echo "my answers hw 1 created"
#Create a hardlink in user2's home directory
sudo ln /home/user1/homework/homework1 /home/user2/homework/homework1
echo "heard link created"
#Create a symbolic link in user3's directory
sudo ln -s /home/user1/homework/homework1 /home/user3/homework/homework1
echo "symbolic link created"
#Display contents of homework for each user
echo "user1:"
sudo cat /home/user1/homework/homework1

echo "user2:"
sudo cat /home/user2/homework/homework1

echo "user3:"
sudo cat /home/user3/homework/homework1

echo " project completed"

#EXTRA CREDIT 
# Find all shell scripts in the current directory
find . -type f -name "*.sh"