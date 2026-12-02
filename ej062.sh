#!/bin/bash

#Pedrimos un valor y con el for recorremos un nummero del 1 al 10 para luego ir multiplicandolo

read -p "Introduce un número para ver su tabla: " num

echo "Tabla del $num"
for i in {1..10}; do
    echo "$num x $i = $((num * i))"
done
