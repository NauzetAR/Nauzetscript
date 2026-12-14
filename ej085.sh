#!/bin/bash

# Funciones a llamar con el source en bilbioteca.sh

linea() {
    echo "--------------------------------------------------"
}

cabecera() {
    local texto="$1"
    linea
    echo "          $texto          "
    linea
}
