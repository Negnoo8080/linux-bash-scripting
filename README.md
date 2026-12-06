# Linux and Bash Scripting

Two small Linux projects: a set of `grep` commands that use regular expressions, and a menu-driven Bash script that manages a CD collection stored in a text file.

Built for Operating Systems (Linux), Sheridan College, Winter 2026. The work was done on a Lubuntu virtual machine.

## Tech stack

- Bash
- `grep` with basic and extended regular expressions
- `awk`
- Lubuntu Linux

## Projects

| Folder | What it is |
|---|---|
| [01-grep-regular-expressions](01-grep-regular-expressions) | Nine `grep` searches on sample text files |
| [02-cd-collection-menu](02-cd-collection-menu) | Bash menu to view, total and search a CD collection |

## Features

**01 grep and regular expressions**
- Case insensitive search across several files (`-i`, `-l`)
- Whole word matches (`-w`) and anchors for the start and end of a line (`^`, `$`)
- Word boundaries (`\b`, `\B`) and character classes, for example words with exactly one vowel, words with no vowels, or a `b` that is not followed by an `e`
- `grep_exercises.sh` runs all nine searches and prints each command with its result

**02 CD collection menu**
- Each record is `Artist;CDName;PurchaseDate;Cost`, stored in `cd_collection.txt`
- Menu options: view the collection, show the total cost, search by artist, search by purchase date, exit
- The total cost is calculated with `awk`, not hard-coded
- Searches are case insensitive and show a message when nothing is found
- Asks for confirmation before exiting, and keeps looping until the user exits

Note: the original script file from the assignment was not saved, only screenshots of it. The menu, the collection data and the cost calculation come from those screenshots. The search and exit options were written again from the assignment requirements.

## How to run

You need Bash (Linux or macOS).

```bash
cd 01-grep-regular-expressions
./grep_exercises.sh
```

```bash
cd 02-cd-collection-menu
./cd_collection_menu.sh
```

## Screenshots

**01 grep and regular expressions**

![grep output](01-grep-regular-expressions/screenshots/grep-output.png)

**02 CD collection menu**

![CD collection menu](02-cd-collection-menu/screenshots/menu-run.png)

## What I learned

- How to write regular expressions with anchors, character classes and word boundaries
- The difference between `grep`, `grep -E`, `-i`, `-w` and `-l`
- How to build a menu in Bash with `while`, `read` and `case`
- How to use `awk` to split a delimited file and add up a column
