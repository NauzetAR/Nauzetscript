#!/bin/bash

#Realizamos una comprobación entre dos rangos de edades siendo desde 16 asta 67 mediante un separador && para que deba coincidir con ambos

read -p "Introduce tu edad: " edad

if [ "$edad" -ge 16 ] && [ "$edad" -le 67 ]; then
    echo "Con $edad años estás en EDAD LABORAL."
else
    echo "Con $edad años NO estás en edad laboral."
fi
