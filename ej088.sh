#!/bin/bash

# Función que comprueba si el valor dado es entero o un valor negativo

validar_numero() {
    local dato="$1"
    if [[ "$dato" =~ ^-?[0-9]+$ ]]; then
        return 0
    else
        return 1
    fi
}

read -p "Introduce el primer valor: " v1
read -p "Introduce el segundo valor: " v2

if ! validar_numero "$v1" || ! validar_numero "$v2"; then
    echo "Uno o ambos datos introducidos no son numeros enteros validos."
    exit 1
fi

echo "Validacion correcta. La suma de $v1 y $v2 es: $((v1 + v2))"
