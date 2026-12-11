#!/bin/bash
for i in {1..10}; do # Indicador de tabla
    echo "TABLA DEL $i"
    for j in {1..10}; do
        echo "$i x $j = $((i * j))" # Multiplicador de tablas
    done
    echo ""
done
