#!/bin/bash 

# prend un chemin en arg1 et dit si c'est file, dir ou inexistant 
if [[ -z "$1" ]]; then 
    echo "Usage ./verif.sh <path_to_verify>"
    exit 1
elif [[ -d "$1" ]]; then 
    echo "Ceci est un directory"
elif [[ -f "$1" ]]; then 
    echo "Ceci est un file"
else 
    echo "Introuvable"
    exit 1
fi

