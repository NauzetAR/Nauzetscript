#!/bin/bash

#Creamos una lista con nombres para luego con el for ir recorriendo esa lista.

nombres=("Carlos" "Ana" "Pedro" "Lucía" "David")

for persona in "${nombres[@]}"; do
    echo "Hola $persona Bienvenido/a."
done
