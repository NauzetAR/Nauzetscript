#!/bin/bash

#Compara si el ID del usuario actual es 0, el usuario root siempre es el ID 0

if [ "$EUID" -ne 0 ]; then
    echo "Error: Hacen falta privilegios de root para ejecutar este script."
    exit 1
fi

echo "Ejecución autorizada: Eres el usuario root."
