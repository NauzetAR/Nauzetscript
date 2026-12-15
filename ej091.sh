#!/bin/bash

carpeta_origen="$1"
destino_backups="$HOME/backups"
fecha_actual=$(date +%F)

if [ ! -d "$carpeta_origen" ]; then # Comprueba que sea un directorio
    echo "$carpeta_origen no es un directorio."
    exit 1
fi

mkdir -p "$destino_backups" # Se crea en caso de no existir

nombre_base=$(basename "$carpeta_origen") # basename quita la ruta y obtiene el ultimo valor de esta

fichero_backup="$destino_backups/${nombre_base}_${fecha_actual}.tar.gz" # Se crea ekçl nombre del backup

# Comprimir la carpeta en el directorio de backups
tar -czf "$fichero_backup" -C "$(dirname "$carpeta_origen")" "$nombre_base" # dirname obtiene la ruta completa sin el ultimo valor (Lo contrario que basename)
echo "Backup creado: $fichero_backup"

# Borrar backups con más de 7 días de antigüedad
find "$destino_backups" -type f -name "*.tar.gz" -mtime +7 -delete
echo "Backups de más de 7 dias eliminados"
