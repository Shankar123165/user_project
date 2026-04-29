#!/bin/bash

echo "----- User Management Project Start -----"

# Username input
echo "Enter username:"
read username

# Group name input
echo "Enter group name:"
read groupname

# Created group
sudo groupadd $groupname
echo "Group $groupname created"

# Create user
sudo usermod -m -g $groupname $username
echo "User $groupname created"

# Set password
echo "Set password for $username"
sudo passwd $username

# Created project folder
sudo mkdir -p /home/$username/project

# Change ownership
sudo chown $username:$groupname /home/$username/project

# Set permissions
sudo chmod 700 /home/$username/project

echo "Project folder created and permissions set"

# Show user details
id $username

echo "----- Project Completed -----"
