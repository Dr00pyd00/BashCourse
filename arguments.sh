#!/bin/bash

echo "Cours sur les args en bash" 

echo "nombre d'args \$# = $#"
echo "arg1 \$1 = $1"
echo "arg2 \$2 = $2"
echo "nom du file \$0 = $0"
echo "retour code \$? = $?"

echo 
echo "test de \$@ avec guillemets = "$@" "
echo "test de \$@ sans guillemets = $@ "

echo "truc1" "truc2"
echo "machin1""machin2"

