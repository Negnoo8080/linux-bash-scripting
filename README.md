# Linux and Bash Scripting

Five Linux projects, in the order I did them: file system commands, file permissions, users and groups, `grep` with regular expressions, and a menu-driven Bash script.

Built for Operating Systems (Linux), Sheridan College, Winter 2026. The work was done on a Lubuntu virtual machine.

## Tech stack

- Bash
- Core Linux commands (`mkdir`, `mv`, `cp`, `rm`, `chmod`, `umask`, `chown`, `ln`)
- User and group commands (`useradd`, `usermod`, `groupadd`, `chpasswd`, `passwd`, `chage`)
- `grep` with basic and extended regular expressions
- `awk`
- Lubuntu Linux

## Projects

| Folder | What it is |
|---|---|
| [01-file-system-commands](01-file-system-commands) | Create, move, rename, copy and delete files and folders |
| [02-file-permissions-umask](02-file-permissions-umask) | Change permissions with letters and numbers, and set the default with `umask` |
| [03-users-groups-permissions](03-users-groups-permissions) | Create users and groups and a shared folder structure with owners, permissions and links |
| [04-grep-regular-expressions](04-grep-regular-expressions) | Nine `grep` searches on sample text files |
| [05-cd-collection-menu](05-cd-collection-menu) | Bash menu to view, total and search a CD collection |

## Features

**01 File system commands**
- Builds a `Unix` folder with `bin`, `conf`, `docs` and `data` inside it
- Saves man pages to files with output redirection (`man sed > sed-info`)
- Moves, renames and copies files, using both absolute and relative paths
- Deletes the whole folder at the end with `rm -r`

**02 File permissions and umask**
- Shows full file details and inode numbers with `ls -li`
- Changes permissions with letters (`chmod u=rwx`, `chmod g=rw-`) and with numbers (`chmod 764`)
- Shows the user's groups and the current `umask`
- Sets `umask 226` so new files are created as `r--r-----`

**03 Users, groups and permissions**
- Creates three users with a home folder, a bash shell and a full name
- Users must change their password at first login and every 60 days (`passwd -e`, `chage -M 60`)
- One temporary account expires after 3 months (`chage -E`)
- Builds `/Entertainment` with a private folder for each user (`chmod 700`)
- The `Shared` folder uses the setgid bit (`chmod 2770`) so new files keep the `entertainment` group
- Adds a symbolic link to `Shared` inside each user folder

Questions from this assignment and my answers:
- **What happens when a user tries to open another user's folder?** Access is denied. Each folder gives full permissions only to its owner and none to anyone else, so other users cannot open it or see its contents.
- **What do members of the cartoons group need to open those folders?** The group needs execute permission on the folders to enter them. To also list the files inside, the group needs read permission.
- **How do you make sure new folders in Shared always get the entertainment group?** Set the setgid bit on `Shared`. Anything created inside it then gets the `entertainment` group automatically.
- **Which group must users be in to write to Shared?** The `entertainment` group, because `Shared` gives full permissions to that group.

**04 grep and regular expressions**
- Case insensitive search across several files (`-i`, `-l`)
- Whole word matches (`-w`) and anchors for the start and end of a line (`^`, `$`)
- Word boundaries (`\b`, `\B`) and character classes, for example words with exactly one vowel, words with no vowels, or a `b` that is not followed by an `e`
- `grep_exercises.sh` runs all nine searches and prints each command with its result

**05 CD collection menu**
- Each record is `Artist;CDName;PurchaseDate;Cost`, stored in `cd_collection.txt`
- Menu options: view the collection, show the total cost, search by artist, search by purchase date, exit
- The total cost is calculated with `awk`, not hard-coded
- Searches are case insensitive and show a message when nothing is found
- Asks for confirmation before exiting, and keeps looping until the user exits

Note: the original script file for project 05 was not saved, only screenshots of it. The menu, the collection data and the cost calculation come from those screenshots. The search and exit options were written again from the assignment requirements.

## How to run

You need Bash. Projects 01, 02, 04 and 05 run on Linux or macOS:

```bash
cd 01-file-system-commands
./file_system_commands.sh
```

Project 01 creates and then deletes a `Unix` folder in your home directory. Project 02 creates `ls.txt`, `cal.txt` and `myfile.txt` in your home directory and removes all their permissions at the end.

Project 03 needs Linux and `sudo`, and it adds real user accounts. Only run it on a test virtual machine:

```bash
cd 03-users-groups-permissions
./setup_users_and_folders.sh
```

## Screenshots

**04 grep and regular expressions**

![grep output](04-grep-regular-expressions/screenshots/grep-output.png)

**05 CD collection menu**

![CD collection menu](05-cd-collection-menu/screenshots/menu-run.png)

## What I learned

- How Linux permissions work for the user, the group and others, and how `umask` sets the default
- How to create and manage users and groups, and use setgid to share a folder with a group
- How to write regular expressions with anchors, character classes and word boundaries
- How to build a menu in Bash with `while`, `read` and `case`, and use `awk` to add up a column
