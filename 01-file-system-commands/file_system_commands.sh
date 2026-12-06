#!/bin/bash
# Basic file system commands: make directories, save man pages to files,
# move, rename, copy with absolute and relative paths, and delete.
# Everything is created under $HOME/Unix and removed at the end.

BASE="$HOME/Unix"

# 1. Create a directory Unix in the home directory
mkdir "$BASE"
ls "$HOME"

# 2. Create the sub-directories bin, conf, docs and data
mkdir "$BASE/bin"
mkdir "$BASE/conf"
mkdir "$BASE/docs"
mkdir "$BASE/data"
ls "$BASE"

# 3. Save the man page for sed into a file with output redirection
man sed > "$BASE/sed-info"
ls -l "$BASE/sed-info"
head -n 5 "$BASE/sed-info"

# 4. Save the man page for join into a file
man join > "$BASE/join-info"
ls -l "$BASE/join-info"
head -n 5 "$BASE/join-info"

# 5. Move both files to docs with one command
mv "$BASE/sed-info" \
   "$BASE/join-info" \
   "$BASE/docs/"
ls "$BASE/docs"

# 6. Change to the home directory
cd "$HOME" || exit 1
pwd

# 7. Rename and move sed-info from docs to bin with one command
mv "$BASE/docs/sed-info" \
   "$BASE/bin/sed-info-renamed"
ls "$BASE/bin"
ls "$BASE/docs"

# 8. Change to the data directory
cd "$BASE/data" || exit 1
pwd

# 9a. Copy both files to conf with relative paths
cp ../bin/sed-info-renamed ../docs/join-info ../conf/

# 9b. Copy both files to conf with absolute paths
cp "$BASE/bin/sed-info-renamed" \
   "$BASE/docs/join-info" \
   "$BASE/conf/"
ls "$BASE/conf"

# 10. Go home and delete Unix with everything inside it
cd "$HOME" || exit 1
rm -r "$BASE"
