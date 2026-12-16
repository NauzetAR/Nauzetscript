#!/bin/bash

conf_samba="/etc/samba/smb.conf"

if [ "$EUID" -ne 0 ]; then
    echo "Debes ejecutar este script como root."
    exit 1
fi

if ! command -v smbd > /dev/null 2>&1; then # Comprobación de samba instalado
    echo "Samba no está instalado. Se instalara"
    apt-get update && apt-get install -y samba
fi

read -p "Introduce el nombre de la carpeta a compartir: " nombre_carpeta

if [ -z "$nombre_carpeta" ]; then # Comprueba que esta vacio la variable
    echo "El nombre de la carpeta no puede estar vacío."
    exit 1
fi

ruta_carpeta="/srv/samba/$nombre_carpeta"
mkdir -p "$ruta_carpeta"
chmod -R 777 "$ruta_carpeta"


if ! grep -q "^\[$nombre_carpeta\]" "$conf_samba"; then # Comprueba que exista un registro y si no se crea
    {
        echo ""
        echo "[$nombre_carpeta]"
        echo "   path = $ruta_carpeta"
        echo "   browseable = yes"
        echo "   read only = no"
        echo "   guest ok = yes"
        echo "   force create mode = 0777"
        echo "   force directory mode = 0777"
    } >> "$conf_samba"
    echo "Sección [$nombre_carpeta] añadida a $conf_samba."
else
    echo "La sección [$nombre_carpeta] ya existe en $conf_samba."
fi

systemctl restart smbd
echo "Servicio Samba reiniciado."
