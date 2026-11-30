#!/bin/bash 

# prend arg1 : nom d'un file cible
# si arg1 : lis chaque ligne et dispay 0
# else retun 'usage' 1

usage() {
    echo "Usage: ./minican <filename> "
    exit 1
}

is_up() {
    # ping renvoi 0 si paquet recu, 1 tout perdu , 2 qq perdu 
    ping -c 1 -W 1 "$1" >/dev/null
}

if [ -z "$1" ]; then
    usage
elif ! [ -f "$1" ]; then
    echo "This is not FILE"
    exit 1 
else 
    while read -r line; do
        if is_up "$line"; then 
            echo "$line UP"
        else 
            echo "$line DOWN"
        fi
    done < "$1"

fi



