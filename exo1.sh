
#!/bin/bash

# Creation dun backup dans /tmp 
backup_dir="/tmp/backup_test"

# verification de arg1 -------------------------------------------
file_to_save=$1 

if [ -z "$file_to_save" ]; then 
    echo "Usage: "$0" <file to save> "
    exit 1
elif [ ! -f "$file_to_save" ]; then 
    echo "This is not a file..." >&2
    exit 1
else 
    echo "Saving backup . . . "
fi

# creer dossier dans tmp si il existe pas. ------------------------

# si un file du meme nom exist: error 
# si dir existe pas: le creer 
# si le dir existe: pass 
if [ -f "$backup_dir" ]; then
    echo "Conflict: a file with backup_dir already exist..." >&2
    exit 1
elif [ ! -e "$backup_dir" ]; then 
    mkdir -p "$backup_dir"
    echo "Directory created: $backup_dir"
else 
    echo "Directory already exist!"
fi

# le nom du file decoller du path complet
file_name=$(basename "$file_to_save")

backup_file_name="${backup_dir}/${file_name}_$(date +%Y-%m-%d_%H-%M-%S).backup"


cp $file_to_save $backup_file_name 
if ! cp "$file_to_save" "$backup_file_name" 2>/dev/null ; then 
    echo "cp cmd failed" >&2
    exit 1
else
    echo "backup created as: $backup_file_name"
fi







