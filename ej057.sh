#!/bin/bash

#Obtenemos el fichero del cliente junto a su combre y extención y comprobamos que cumpla con el case

read -p "Introduce un archivo junto a su extension: " fichero

case "$fichero" in
    *.txt)
        echo "Es un fichero de texto (.txt)."
        ;;
    *.sh)
        echo "Es un script de Shell (.sh)."
        ;;
    *.jpg|*.png)
        echo "Es una imagen (.jpg / .png)."
        ;;
    *)
        echo "Tipo de extensión desconocido o sin extensión."
        ;;
esac














