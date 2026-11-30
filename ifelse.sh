#!/bin/bash

echo "if else lesson"
echo 

# TESTS 
# [ -f "$1" ]  => verifie si arg est un file 
# [ -d "$1" ]  => verifie si arg est un dir 
# [ -z "$1" ]  => verifie si arg est un 0/vide 

# test la valeur de arg1
if [[ $1 == "pomme" ]]; then
    echo "le arg1 est bien pomme" 
else 
    echo "le arg1 est PAS pomme"
fi

# tester si arg1 est un file 
if [ -f "$1" ]; then 
    echo "$1 est un file"
else 
    echo "$1 est PAS un file"
fi

# tester si arg1 est vide 
if [ -z "$1" ]; then 
    echo "arg1 VIDE"
fi

# tester arg2 ET elif

if [ "$2" == "koko" ]; then 
    echo "arg2 est koko"
elif [ "$2" == "kiki" ]; then 
    echo "arg2 est kiki"
else 
    echo "arg2 correspond pas"
fi



