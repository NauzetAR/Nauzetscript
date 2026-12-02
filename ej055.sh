#!/bin/bash

#Comprueba con una variable dada por el usuario el estado de un servicio y muestra un mensaje diferente para cada estado

servicio="$1"
estado=$(systemctl is-active "$servicio" 2>/dev/null)

case "$estado" in
    active)
        echo "El servicio '$servicio' está ACTIVO (en ejecución)."
        ;;
    inactive)
        echo "El servicio '$servicio' está INACTIVO (detenido)."
        ;;
    failed)
        echo "El servicio '$servicio' ha FALLADO al iniciar."
        ;;
    *)
        echo "El servicio '$servicio' no existe o se encuentra en estado desconocido ('$estado')."
        ;;
esac
