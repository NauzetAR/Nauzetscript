#!/bin/bash

servicio="$1"
fichero_log="/var/log/vigilante.log"

if [ "$EUID" -ne 0 ]; then
    echo "Debes ejecutar este script como root."
    exit 1
fi

if [ -z "$servicio" ]; then
    echo "Servicio no conocido"
    exit 1
fi

fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")

if systemctl is-active --quiet "$servicio"; then
    echo "[$fecha_hora] OK: el servicio '$servicio' está activo." >> "$fichero_log"
else
    echo "[$fecha_hora] AVISO: el servicio '$servicio' está caído. Se intentara reiniciar" >> "$fichero_log"
    if systemctl restart "$servicio"; then
        echo "[$fecha_hora] RECUPERADO: '$servicio' reiniciado correctamente." >> "$fichero_log"
    else
        echo "[$fecha_hora] ERROR: no se ha podido reiniciar '$servicio'." >> "$fichero_log"
    fi
fi
