#!/bin/bash
# Creates three users, two groups and a shared folder structure under
# /Entertainment with owners, permissions, setgid and symbolic links.
# Run on a Linux test machine or virtual machine only: it needs sudo and
# it adds real user accounts. The simple passwords are the sample values
# from the assignment, and every user must change them at first login.

# Groups
sudo groupadd cartoons
sudo groupadd entertainment

# Users: home folder, bash shell, full name, password,
# change password at first login, and change it every 60 days
sudo useradd -m -d /home/jetsong -s /bin/bash -c "George Jetson" jetsong
echo 'jetsong:jetsong' | sudo chpasswd
sudo passwd -e jetsong
sudo chage -M 60 jetsong

sudo useradd -m -d /home/flintstonef -s /bin/bash -c "Fred Flintstone" flintstonef
echo 'flintstonef:flintstonef' | sudo chpasswd
sudo passwd -e flintstonef
sudo chage -M 60 flintstonef

sudo useradd -m -d /home/bravoj -s /bin/bash -c "Johnny Bravo" bravoj
echo 'bravoj:bravoj' | sudo chpasswd
sudo passwd -e bravoj
sudo chage -M 60 bravoj
# Johnny is temporary: the account expires in 3 months
sudo chage -E "$(date -d "+3 months" +%F)" bravoj

# Group membership
sudo usermod -aG cartoons jetsong
sudo usermod -aG cartoons flintstonef
sudo usermod -aG cartoons bravoj
sudo usermod -aG entertainment jetsong
sudo usermod -aG entertainment flintstonef
sudo usermod -aG entertainment bravoj
sudo usermod -aG entertainment "$USER"

# Folder structure
sudo mkdir -p /Entertainment/Cartoons/Jetsons
sudo mkdir -p /Entertainment/Cartoons/Flintstones
sudo mkdir -p /Entertainment/Cartoons/JohnnyBravo
sudo mkdir -p /Entertainment/Shared/Shows
sudo mkdir -p /Entertainment/Shared/Movies

# Owners and groups
sudo chown root:cartoons /Entertainment/Cartoons
sudo chown -R jetsong:cartoons /Entertainment/Cartoons/Jetsons
sudo chown -R flintstonef:cartoons /Entertainment/Cartoons/Flintstones
sudo chown -R bravoj:cartoons /Entertainment/Cartoons/JohnnyBravo
sudo chown -R root:entertainment /Entertainment/Shared
sudo chown root:entertainment /Entertainment/Shared/Shows
sudo chown root:entertainment /Entertainment/Shared/Movies

# Permissions: each user folder is private to its owner.
# Shared uses setgid (the 2 in 2770) so new files keep the entertainment group.
sudo chmod 700 /Entertainment/Cartoons/Jetsons
sudo chmod 700 /Entertainment/Cartoons/Flintstones
sudo chmod 700 /Entertainment/Cartoons/JohnnyBravo
sudo chmod 2770 /Entertainment/Shared
sudo chmod 2770 /Entertainment/Shared/Shows
sudo chmod 2770 /Entertainment/Shared/Movies

# A link to Shared inside each user folder
sudo ln -s /Entertainment/Shared /Entertainment/Cartoons/Jetsons/SharedFolder
sudo ln -s /Entertainment/Shared /Entertainment/Cartoons/Flintstones/SharedFolder
sudo ln -s /Entertainment/Shared /Entertainment/Cartoons/JohnnyBravo/SharedFolder

# Check the result
sudo apt install -y tree
grep -i '^jetsong\|^flintstone\|^bravoj' /etc/{passwd,group}
sudo tree /Entertainment/
sudo ls -lR /Entertainment/ | sed '/^[[:space:]]*$\|^total.*/d'
