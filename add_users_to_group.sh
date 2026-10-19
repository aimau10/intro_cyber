#!/bin/bash

# Usernames to add to the students group
users=("rpatel" "alee" "atanaka")

# create the group users by looping trough each sername in the array 
for user in "${users[@]}"
do 
# Addthe current user to the students group 
sudo usermod -aG students "$user"
done
echo "All users have been addedto the students group"
