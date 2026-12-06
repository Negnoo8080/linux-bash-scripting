#!/bin/bash
# grep and regular expression exercises.
# Run from this folder: ./grep_exercises.sh

cd "$(dirname "$0")" || exit 1

run() {
    echo
    echo "== $1"
    echo "\$ $2"
    eval "$2"
}

run "1. Files that contain \"little Mary\" (case insensitive)" \
    "grep -il \"little Mary\" files/f*.txt"

run "2. Lines with the word America or america" \
    "grep -Ew \"[Aa]merica\" files/f3.txt"

run "3. Lines that begin with The or the" \
    "grep -E \"^[Tt]he\" files/f3.txt"

run "4. Lines that end with a period" \
    "grep '\\.\$' files/f3.txt"

run "5. Lines that begin with The or the and end with a period" \
    "grep -E \"^[Tt]he.*\\.\$\" files/f3.txt"

run "6. Lines with a word that has exactly one vowel" \
    "grep -Ei '\\b[^aeiou ]*[aeiou][^aeiou ]*\\b' files/f3.txt"

run "7. Lines with a 'b' that is not followed by 'e'" \
    "grep -Ei '\\bb[^e ]|\\B[bB][^eE]' files/f3.txt"

run "8. Lines with a word that starts and ends with a consonant and has only vowels in between" \
    "grep -Ei '\\b[b-df-hj-np-tv-z][aeiou]+[b-df-hj-np-tv-z]\\b' files/f3.txt"

run "9. Lines with a word that has no vowels" \
    "grep -Ei '\\b[b-df-hj-np-tv-z]+\\b' files/f3.txt"
