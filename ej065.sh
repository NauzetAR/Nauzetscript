#!/bin/bash

#Realizamos una cuenta atras con un for para cuando se muestre tener que esperar un segundo y al final mostrara el mensaje de despegue

for i in {10..0}; do
    echo "$i"
    sleep 1
done
echo "¡Despegue!"
