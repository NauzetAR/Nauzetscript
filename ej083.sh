#!/bin/bash

# Primera funcion compara cual es mayor y la segunda si el resto da 0 es par indicando un return con el resultado

maximo() {
    if [ "$1" -gt "$2" ]; then
        echo "$1"
    else
        echo "$2"
    fi
}

es_par() {
    if [ $(($1 % 2)) -eq 0 ]; then
        return 0 # 0 indica exito en Bash (Es par)
    else
        return 1 # 1 indica error en Bash (No es par)
    fi
}

# Prueba de maximo
may=$(maximo "$1" "$2")
echo "El número máximo entre $1 y $2 es: $may"

# Prueba de es_par
read -p "Introduce un número para comprobar si es par: " n
es_par "$n"

if [ $? -eq 0 ]; then
    echo "El número $n ES PAR."
else
    echo "El número $n ES IMPAR."
fi
