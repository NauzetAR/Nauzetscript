#!/bin/bash

#Variable para el año

read -p "Introduce un año: " anio

#Comprobación de años bisiestos

if [ $((anio % 400)) -eq 0 ]; then
    echo "El año $anio ES bisiesto."
elif [ $((anio % 100)) -eq 0 ]; then
    echo "El año $anio NO es bisiesto."
elif [ $((anio % 4)) -eq 0 ]; then
    echo "El año $anio ES bisiesto."
else
    echo "El año $anio NO es bisiesto."
fi
