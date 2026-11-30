#!/bin/bash 

# READ ===========================================================================

# read <nom> -> attend un stdin puis le prend dans la variable $nom 
# read -p <text de prompt: ecris ton nom: > <nom> -> meme chose avec un prompt

# avec redirection
# read truc < /etc/hostname 

# plusisurs lignes:  { read a; read b; read c; } < fruits

# ATTENTON TOUJOURS mettre read -r -> raw ( lit brut ne skip las les '\' 

while read -r line; do 
    echo "je test : "$line" " 
done < ips


