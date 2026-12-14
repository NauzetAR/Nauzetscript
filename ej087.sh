#!/bin/bash

# Creación de factorial recursivo mediante función, se llama a si mismo para obtener el valor anterior y realizar el factorial

factorial_recursivo() {
    local n=$1
    if [ "$n" -le 1 ]; then
        echo 1
    else
        local anterior=$(factorial_recursivo $((n - 1)))
        echo $((n * anterior))
    fi
}

read -p "Introduce un número: " num

if [ "$num" -lt 0 ]; then
    echo "No existe el factorial de un número negativo."
    exit 1
fi

res=$(factorial_recursivo "$num")
echo "El factorial de $num es: $res"
