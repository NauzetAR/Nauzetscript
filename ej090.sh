#!/bin/bash

# Creamos las funciones a llamar durante el menu para luego establecer el menu con la salida "$salir' = 0 y mientras que su valor no sea diferente no se saldra del menu, -r evita el uso de \ y -p permite texto

mostrar_fecha() {
    echo "Fecha y hora del sistema"
    date +"%Y-%m-%d %H:%M:%S"
}

mostrar_espacio() {
    echo "Espacio libre del sistema"
    df -h
}

mostrar_usuarios() {
    echo "Usuarios conectados"
    who
}

opcion=""
salir=0

while [ "$salir" -eq 0 ]; do
    echo "Menu con funciones"
    echo ""
    echo "1) Mostrar fecha y hora"
    echo "2) Consultar espacio libre"
    echo "3) Listar usuarios conectados"
    echo "0) Salir"
    echo ""
    read -r -p "Selecciona una opción: " opcion
    echo ""

    case "$opcion" in
        1) mostrar_fecha ;;
        2) mostrar_espacio ;;
        3) mostrar_usuarios ;;
        0)
            echo "Saliendo del menu"
            salir=1
            ;;
        *) echo "Valor no permitido" ;;
    esac

    echo ""
done
