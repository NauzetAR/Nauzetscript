#!/bin/bash

# Funcion compara los archivos existentes para luego con un parametro dado comprovar la existencia de otro

comprobar_fichero() {
    local ruta="$1"

    if [ -f "$ruta" ]; then
        echo "La ruta '$ruta' es un ficheri regular."
    elif [ -d "$ruta" ]; then
        echo "La ruta '$ruta' es un directorio."
    elif [ ! -e "$ruta" ]; then
        echo "La ruta '$ruta' no existe."
    else
        echo "La ruta '$ruta' es otro tipo."
    fi
}

comprobar_fichero "/etc/passwd"
comprobar_fichero "/tmp"
comprobar_fichero "$1"
