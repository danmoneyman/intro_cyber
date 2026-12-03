#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd -m "$username"

# makes directories for all the users
    sudo mkdir -p "/home/$username/homework"
    sudo mkdir -p "/home/$username/projects"

    done

# creates file "homework1" and puts line "My Answers" in
    sudo touch /home/atanaka/homework/homework1
     echo "My Answers" > /home/atanaka/homework/homework1

# creates a hard link from alee to atanaka
    sudo ln /home/atanaka/homework/homework1 /home/alee/homework/homework1

# creates a symbolic link from rpatel to atanaka
    sudo ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1

# prints contents of homework1 for each users terminal
sudo cat /home/atanaka/homework/homework1
sudo cat /home/alee/homework/homework1
sudo cat /home/rpatel/homework/homework1

echo "Successfully created users"