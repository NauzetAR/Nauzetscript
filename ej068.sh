#!/bin/bash

#Signamos las variables antes de acceder y con el until asta que clave sea 'secreto' no saldra del buvle contnado los intentos 

clave=""
intentos=0

until [ "$clave" = "secreto" ]; do
    read -p "Introduce la contraseña: " clave
    ((intentos++))
done

echo "Acceso concedido tras $intentos intentos"
