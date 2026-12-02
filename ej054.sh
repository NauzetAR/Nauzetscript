#!/bin/bash

#Variable obtenia por el usuario
opcion="$1"


#Case que elige para mostrar el contenido con el parametro solicitados.
case "$opcion" in
    -f)
        echo "Fecha actual: $(date +%d/%m/%Y)"
        ;;
    -u)
        echo "Usuario actual: $USER"
        ;;
    -d)
        echo "Directorio de trabajo: $(pwd)"
        ;;
    -h)
        echo "Ayuda del script $0:"
        echo "  -f : Muestra la fecha actual"
        echo "  -u : Muestra el usuario actual"
        echo "  -d : Muestra el directorio de trabajo"
        echo "  -h : Muestra este mensaje de ayuda"
        ;;
    *)
        echo "Opción no válida. Usa '$0 -h' para ver la ayuda."
        exit 1
        ;;
esac
