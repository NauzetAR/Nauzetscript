#!/bin/bash

equipo=$(hostname)
fecha=$(date +%F)
fichero_informe="informe_${equipo}_${fecha}.txt"

{
    echo "Informe del equipo ($equipo - $fecha)"
    echo ""
    echo "Sistema operativo"
    grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"' # Obtiene el nombre del sistema y obtiene el valor en la segunda columna con cut para luego eliminar las doble comillas con tr -d
    echo ""
    echo "Kernel"
    uname -r
    echo ""
    echo "Dirección IP"
    hostname -I
    echo ""
    echo "Uptime"
    uptime -p
    echo ""
    echo "Disco"
    df -h
    echo ""
    echo "Memoria"
    free -h
    echo ""
    echo "Top 5 procesos por CPU"
    ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6
} > "$fichero_informe"

echo "Informe guardado en '$fichero_informe'."
