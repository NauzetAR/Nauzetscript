#!/bin/bash

ruta_busqueda="$1"

if [ -z "$ruta_busqueda" ] || [ ! -d "$ruta_busqueda" ]; then
    echo "Uso: $0 <directorio>"
    exit 1
fi

total_ficheros=$(find "$ruta_busqueda" -type f \( -name "*.tmp" -o -name "*~" \) | wc -l)

if [ "$total_ficheros" -eq 0 ]; then
    echo "No hay ficheros *.tmp ni *~ en '$ruta_busqueda'."
    exit 0
fi

espacio_ocupado=$(find "$ruta_busqueda" -type f \( -name "*.tmp" -o -name "*~" \) -exec du -ch {} + 2>/dev/null | tail -n 1 | awk '{print $1}')

echo "Se han encontrado $total_ficheros fichero(s) temporal(es) ($espacio_ocupado en total)."
read -p "¿Borrar estos ficheros? (s/n): " confirmar

case "$confirmar" in
    s|S)
        find "$ruta_busqueda" -type f \( -name "*.tmp" -o -name "*~" \) -delete
        echo "Ficheros temporales eliminados."
        ;;
    *)
        echo "No se ha borrado ningún fichero."
        ;;
esac
