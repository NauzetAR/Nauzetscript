#!/bin/bash
read -p "Introduce un número entero positivo: " n

if [ "$n" -lt 0 ]; then
    echo "Error: El factorial no está definido para números negativos."
    exit 1
fi

num=$n
factorial=1

while [ $num -gt 1 ]; do
    factorial=$((factorial * num))
    ((num--))
done

echo "El factorial de $n ($n!) es: $factorial"
