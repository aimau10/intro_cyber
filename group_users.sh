#!/bin/bash

# This script creates multiple groups based on an array of group names.
#
# Group name array
groupnames=("developers" "admins" "users")

# create the group by looping through the array
for username in "${usernames[@]}"
do
    sudo  groupadd -m "$groupname"
done
echo "Successfully created groups"