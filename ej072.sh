#!/bin/bash
for i in {1..10}; do
    nombre=$(printf "fich%02d.txt" "$i") # Remplaza %02 por $i
    touch "$nombre"
done

creados=$(ls -1 fich[0-9][0-9].txt 2>/dev/null | wc -l) # Cuenta los archivos que coincidan
echo "Ficheros creados en total: $creados"
