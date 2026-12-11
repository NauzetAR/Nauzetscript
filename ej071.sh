#!/bin/bash
secreto=$(( (RANDOM % 100) + 1 )) # Aleatorio por el resto más uno
intento=0
num=-1

echo "Adivina un numero del 1 al 100."

while [ "$num" -ne "$secreto" ]; do
    read -p "Introduce tu numero: " num
    ((intento++))

    if [ "$num" -lt "$secreto" ]; then
        echo "Es mayor"
    elif [ "$num" -gt "$secreto" ]; then
        echo "Es menor"
    else
        echo "Has acertado el numero $secreto en $intento intentos."
    fi
done
