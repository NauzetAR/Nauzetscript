#!/bin/bash

#Primero con un if comprobaoms que el archivo dado sea un fichero para luego con el while ir mostrando linea por linea, IFS para contar espacios que tengan espacios o tabulaciones y el -r para ir contando las lineas tambien el contador que se suma para ir mostrando las posiciones de las lineas

read -p "Introduce el nombre del fichero a leer: " fichero

if [ ! -f "$fichero" ]; then
    echo "El fichero no existe."
    exit 1
fi

contador=1
while IFS= read -r linea; do
    echo "$contador: $linea"
    ((contador++))
done < "$fichero"
