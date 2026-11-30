
dire_bjr() {
    if [ -z "$1" ]; then
        echo "j'ai pas ton nom" 
        exit 1
    fi

    echo "Bonjour $1 !!" 
}

dire_bjr 
