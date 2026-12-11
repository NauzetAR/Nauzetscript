#!/bin/bash
read -p "Introduce la altura de la pirámide (N): " n

for ((i=1; i<=n; i++)); do # Indica las lineas a imprimir

    for ((j=i; j<n; j++)); do # Añade los espacios de las finlas
        echo -n " "
    done

    for ((k=1; k<=(2*i-1); k++)); do # Calcula los * multiplicando $i menos uno para la simetria
        echo -n "*"
    done
    # Salto de línea al terminar la fila
    echo ""
done
