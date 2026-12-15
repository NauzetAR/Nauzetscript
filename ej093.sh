#!/bin/bash

if [ -z "$1" ]; then # Comprueba que el parametro dado exista y en caso de no se añade por defecto 80
    umbral=80
else
    umbral="$1"
fi

fichero_log="./fichero.log"

if [ ! -f "$fichero_log" ]; then
    touch "$fichero_log"
fi

if ! [[ "$umbral" =~ ^[0-9]+$ ]]; then
    echo "El umbral debe ser un numero entero."
    exit 1
fi

# -x (Excluye puntos temporales), -h (Formato legible), -P (Sin salto de linea), NR>1 (Ignora cabezera), while (Obtiene los datos y asigna el $5 a uso y $6 a punto de montaje en cada linea)

df -hP -x tmpfs -x devtmpfs -x overlay | awk 'NR>1 {print $5, $6}' | while read -r uso punto_montaje; do
    porcentaje=${uso%\%} # Convierte el porcentaje usado en un numero entero
    if [ "$porcentaje" -gt "$umbral" ]; then
        fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")
        aviso="[$fecha_hora] ALERTA: '$punto_montaje' está al ${porcentaje}% (umbral: ${umbral}%)"
        echo "$aviso"
        echo "$aviso" >> "$fichero_log"
    fi
done
