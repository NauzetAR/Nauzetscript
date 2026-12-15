#!/bin/bash

carpeta_logs="$1"
tam_max_kb="$2"

if [ -z "$carpeta_logs" ] || [ -z "$tam_max_kb" ]; then # Si falta parametro indica como se debe colocar
    echo "Uso: $0 <carpeta_logs> <tamano_max_kb>"
    exit 1
fi

if [ ! -d "$carpeta_logs" ]; then
    echo "'$carpeta_logs' no es un directorio."
    exit 1
fi

if ! [[ "$tam_max_kb" =~ ^[0-9]+$ ]]; then
    echo "El tamaño máximo debe ser un número entero en KB."
    exit 1
fi

mkdir -p "$carpeta_logs/antiguos"
fecha=$(date +%F)

for fichero in "$carpeta_logs"/*.log; do # Recorre todo los archivos que terminen en .log
    [ -f "$fichero" ] || continue # En caso de no encontrar ningun fichero se continua 

    tam_actual_kb=$(du -k "$fichero" | awk '{print $1}') # du (Calcula el peso en kb)

    if [ "$tam_actual_kb" -gt "$tam_max_kb" ]; then
        nombre=$(basename "$fichero" .log)
        destino="$carpeta_logs/antiguos/${nombre}_${fecha}.log.gz"

        gzip -c "$fichero" > "$destino" # -c no elimina el archivo original
        : > "$fichero" # Mantiene las propiedades en caso de uso por parte de un servicio
        echo "Rotado: $fichero -> $destino"
    fi
done