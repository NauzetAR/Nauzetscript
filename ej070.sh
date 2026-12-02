
#!/bin/bash

# $# Comprueba que el parametro dado no este en blanco y con el for verificamos que el parametro sea un fichero o no

if [ $# -eq 0 ]; then
    echo "No has introducido ningún parametro."
    echo "Uso: $0 <elemento1> <elemento2>"
    exit 1
fi

for fichero in "$@"; do
    if [ -f "$fichero" ]; then
        echo "$fichero: es un fichero existente."
    else
        echo "$fichero: NO es un fichero existente."
    fi
done
