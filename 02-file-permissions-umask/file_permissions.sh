#!/bin/bash
# File permissions with chmod (letters and numbers), groups and umask.
# Creates ls.txt, cal.txt and myfile.txt in the home directory.

# 1. Create two files with output redirection
man ls > "$HOME/ls.txt"
cal 6 2019 > "$HOME/cal.txt"
ls -l "$HOME/ls.txt" "$HOME/cal.txt"

# 2. Show full details and inode numbers
ls -li "$HOME/ls.txt" "$HOME/cal.txt"

# 3. User permissions to rwx (letters)
chmod u=rwx "$HOME/ls.txt" "$HOME/cal.txt"

# 4. Group permissions to rw- (letters)
chmod g=rw- "$HOME/ls.txt" "$HOME/cal.txt"

# 5. Others to r-- (numbers): user rwx = 7, group rw- = 6, others r-- = 4
chmod 764 "$HOME/ls.txt" "$HOME/cal.txt"

# 6. Show the updated permissions
ls -l "$HOME/ls.txt" "$HOME/cal.txt"

# 7. List the groups of the current user
groups

# 8. Show the current user mask
umask

# 9. New files should be r-- for user, r-- for group and --- for others.
#    Files start from 666, and 666 minus 226 gives 440 (r--r-----).
umask 226
touch "$HOME/myfile.txt"
ls -l "$HOME/myfile.txt"

# 10. Remove all permissions from the three files
chmod 000 "$HOME/ls.txt" "$HOME/cal.txt" "$HOME/myfile.txt"
ls -l "$HOME/ls.txt" "$HOME/cal.txt" "$HOME/myfile.txt"
