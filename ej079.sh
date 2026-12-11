#!/bin/bash
log="monitor.log"
> "$log"

echo "Iniciando monitorización..."

for i in {1..3}; do
    hora=$(date +"%H:%M:%S")
    carga=$(uptime | awk -F'load average:' '{print $2}')
    echo "[$hora] Carga promedio:$carga" >> "$log"
    echo "Muestra $i registrada..."
    if [ $i -lt 3 ]; then
        sleep 5
    fi
done

echo -e "\nContenido de $log"
cat "$log"
