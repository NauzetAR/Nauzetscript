#!/bin/bash

#Establecemos que la variable sea un valor negativo  para evitar acceso a las opciones, creaos un while que mostrara un meno siempre y cuando el valor no sea 0 y con un case se mostrara los resultados

opcion=-1

while [ "$opcion" -ne 0 ]; do
    echo "Menu principal "
    echo ""
    echo "1) Fecha"
    echo "2) Usuarios conectados"
    echo "3) Directorio actual"
    echo "0) Salir"
    read -p "Selecciona una opción [0-3]: " opcion

    case "$opcion" in
        1)
            echo "Fecha actual: $(date)"
            ;;
        2)
            echo "Usuarios conectados:"
            who
            ;;
        3)
            echo "Directorio actual: $(pwd)"
            ;;
        0)
            echo "Saliendo del programa"
            ;;
        *)
            echo "Opción no válida."
            ;;
    esac
    echo ""
done
