#!/bin/bash

#El primer if comprueba que el caracter dado es una sola mediante una comparación de si no coincide con una sola

read -p "Introduce una sola letra: " letra

if ! [[ "$letra" =~ ^[a-zA-ZáéíóúÁÉÍÓÚ]$ ]]; then
    echo "Error: Debe introducir ÚNICAMENTE una sola letra."
    exit 1
fi

case "$letra" in
    [aeiouAEIOUáéíóúÁÉÍÓÚ])
        echo "La letra '$letra' es una VOCAL."
        ;;
    *)
        echo "La letra '$letra' es una CONSONANTE."
        ;;
esac
