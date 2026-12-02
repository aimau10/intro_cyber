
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
mkdir /home/user1/homework /home/user1/project
mkdir  /home/user2/homework /home/user2/project
mkdir /home/user3/homework /home/user3/project
done 
echo "diretoryes created"
#Create homework1 in user1's directory
echo "my answers" /home/user1/homework/homework1
echo "my answers hw 1 created"
#Create a hardlink in user2's home directory
ln /home/user1/homework/homework1 /home/user2/homework/homework1
echo "heard link created"
#Create a symbolic link in user3's directory
ln -s /home/user1/homework/homework1 /home/user3/homework/homework1
echo "symbolic link created"
#Display contents of homework for each user
echo "user1:"
cat /home/user1/homework/homework1

echo "user2:"
cat /home/user2/homework/homework1

echo "user3:"
cat /home/user3/homework/homework1

echo " project completed"

