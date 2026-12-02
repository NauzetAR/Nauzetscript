#!/bin/bash

#Pedimos un numero y asignamos las variables i = 1 y suma = 0 para luego con el while ir comparando para que en cada vuelta la suma aumente y el $i aumente asta llegar al limite establecido

read -p "Introduce un numero límite : " n

i=1
suma=0

while [ $i -le $n ]; do
    suma=$((suma + i))
    ((i++))
done

echo "La suma de los enteros de 1 a $n es: $suma"
