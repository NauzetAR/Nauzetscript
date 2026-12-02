#!/bin/bash

#Pedimos los múmeros y el operando para luego con el case realizar la opetación evitando que en la division sea entre 0

read -p "Introduce el primer número: " n1
read -p "Introduce la operación (+, -, *, /): " op
read -p "Introduce el segundo número: " n2

case "$op" in
    +)
        echo "Resultado: $((n1 + n2))"
        ;;
    -)
        echo "Resultado: $((n1 - n2))"
        ;;
    x|X|\*)
        echo "Resultado: $((n1 * n2))"
        ;;
    /)
        if [ "$n2" -eq 0 ]; then
            echo "Error: No es posible dividir por cero."
        else
            echo "Resultado: $((n1 / n2))"
        fi
        ;;
    *)
        echo "Operación no válida."
        ;;
esac
