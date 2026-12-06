#!/bin/bash
# CD collection menu
# Each line in the collection file is: Artist;CDName;PurchaseDate;Cost

music_file="$(dirname "$0")/cd_collection.txt"

while true
do
    echo "========== Music Collection Menu =========="
    echo "1. View the contents of the music collection file"
    echo "2. View the cost of the entire collection"
    echo "3. Search for all CDs from a particular artist"
    echo "4. Search for all CDs purchased on a specific date"
    echo "5. Exit"
    echo "==========================================="
    read -p "Enter your choice: " choice

    case $choice in
        1)
            echo "----- Music Collection -----"
            cat "$music_file"
            echo "----------------------------"
            ;;
        2)
            echo "----- Total Cost -----"
            awk -F';' '{sum += $4} END {print "Total cost of collection: " sum}' "$music_file"
            ;;
        3)
            read -p "Enter the artist name: " artist
            result=$(awk -F';' -v a="$artist" 'tolower($1) == tolower(a)' "$music_file")
            if [ -n "$result" ]; then
                echo "$result"
            else
                echo "Nothing is found for the artist specified"
            fi
            ;;
        4)
            read -p "Enter the purchase date (for example: March 15, 2021): " pdate
            result=$(awk -F';' -v d="$pdate" 'tolower($3) == tolower(d)' "$music_file")
            if [ -n "$result" ]; then
                echo "$result"
            else
                echo "Nothing is found for the date specified"
            fi
            ;;
        5)
            read -p "Are you sure you want to exit? (Y/N): " confirm
            if [ "$confirm" = "Y" ] || [ "$confirm" = "y" ]; then
                echo "Goodbye."
                exit 0
            fi
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac
    echo
done
