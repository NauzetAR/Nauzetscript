#!/bin/bash

# Iniciamos la funcion para que sume los valores dados externamente y luego guardamos el resultado del llamado dentro de una variable para luego mostrarlo por pantalla

suma() {
    local num1="$1"
    local num2="$2"
    echo $((num1 + num2))
}

# Captura de la salida generada por la función mediante sustitución de comandos
resultado=$(suma "$1" "$2")

echo "El resultado de la suma de los dos números es: $resultado"
