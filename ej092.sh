#!/bin/bash

fichero_usuarios="$1"
creados=0
omitidos=0
grupos_creados=0

if [ "$EUID" -ne 0 ]; then # Usuario root
    echo "Debes ejecutar este script como root."
    exit 1
fi

if [ -z "$fichero_usuarios" ] || [ ! -f "$fichero_usuarios" ]; then # Contenido y fichero existente
    echo "El archivo proporcionado debe tener contenido y ser un fichero."
    exit 1
fi

while IFS=: read -r usuario grupo; do # En caso de haber una linea en blanco o usuario y grupo incompleto se salta 
    if [ -z "$usuario" ] || [ -z "$grupo" ]; then
        continue
    fi


    if ! getent group "$grupo" > /dev/null; then # getent cumprueba que exista en el sistema
        groupadd "$grupo"
        ((grupos_creados++))
    fi


    if id "$usuario" > /dev/null 2>&1; then
        echo "El usuario: '$usuario' ya existe."
        ((omitidos++))
    else
        useradd -m -g "$grupo" -s /bin/bash "$usuario" # -m Home, -g grupo y -s shell
        echo "Creado: '$usuario' en el grupo '$grupo'."
        ((creados++))
    fi
done < "$fichero_usuarios"

echo "Resumen"
echo "Grupos creados: $grupos_creados"
echo "Usuarios creados: $creados"
echo "Usuarios omitidos: $omitidos"
