#!/bin/bash
encontrados=0

for fich in *.txt; do
    if [ -f "$fich" ]; then
        mv "$fich" "bak_$fich"
        echo "Renombrado: $fich -> bak_$fich"
        ((encontrados++))
    fi
done

if [ "$encontrados" -eq 0 ]; then
    echo "No se encontraron ficheros .txt para renombrar."
fi
