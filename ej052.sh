#!/bin/bash

#Dependiendo del numero mostrara el dia correspondiente

read -p "Introduce un número del 1 al 7: " dia

case "$dia" in
    1) echo "Lunes" ;;
    2) echo "Martes" ;;
    3) echo "Miércoles" ;;
    4) echo "Jueves" ;;
    5) echo "Viernes" ;;
    6) echo "Sábado" ;;
    7) echo "Domingo" ;;
    *) echo "Opción no válida. Debe ser entre 1 y 7." ;;
esac
