#!/bin/bash

#Bucle for que comprueba todo los elementos del directorio actual para luego con el if y el -f comprobar que son arcihvos y no cualquier otro elemento y con el stat -c%s obtenemos el estapcio de los elementos

for elemento in *; do
    if [ -f "$elemento" ]; then
        tamano=$(stat -c%s "$elemento")
        echo "$elemento ocupa $tamano bytes."
    fi
done
