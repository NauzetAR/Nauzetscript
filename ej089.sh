#!/bin/bash

# Creamos la función estableciendo la variable y los tiempos a registrar para despeus comprobar la existencia del fichero log, en caso de no serlo se crea y añade el mensaje junto al tiempo.

log="actividad.log"

log_msg() {
    local mensaje="$1"
    local tiempo="$(date "+%Y-%m-%d %H:%M:%S")"

    if [ ! -e "$log" ]; then
        echo "El fichero '$log' no exite, se va a crear."
        touch "$log"
    fi

    echo "[$tiempo] $mensaje" >> "$log"
}

log_msg "Inicio de comprobación de script."
log_msg "Segunda comprobación."
log_msg "Fin de comprobación."

echo "Registros guardados en '$log':"
cat "$log"
