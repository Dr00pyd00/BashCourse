
#!/bin/bash


echo "for loop avec {0..10..2} python style: "
# {debut..fin..pas}
for i in {0..10..2}; do 
    echo "$i"
done

# pour sauter ligne soit echo seul soit:
printf "\nje tente avec print de sauter des lignes \n\n"

for item in $@; do 
    echo "$item"
done

printf "\navec le style en C: \n"

for ((i=0;i<5;i++)); do 
    echo $i
done

# print workin dir 
echo "le pwd \$PWD = $PWD"

# on peut chercher des files par exemple 
echo "recherche des files *.sh du dossier courant:"
for file in *.sh; do 
    echo " -> $file "
done 

# creer une liste "" pas obligatoire si mot simple
name_l=("koko" "kiki le grand" kuku)
echo "${name_l[@]}"

# on met les "" entre la valeur total pour preserver les separators
for name in "${name_l[@]}"; do  
    echo " - $name"
done




