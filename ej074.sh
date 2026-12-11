#!/bin/bash
suma=0
n=1

echo "Introduce numeros enteros (0 para terminar, negativos se ignoran):"

while [ "$n" -ne 0 ]; do
    read -p "Número: " n

    if [ "$n" -eq 0 ]; then
        break
    elif [ "$n" -lt 0 ]; then
        echo " (Numero negativo ignorado)"
        continue
    else
        suma=$((suma + n))
    fi
done

echo "La suma de todos los numeros positivos introducidos es: $suma"
