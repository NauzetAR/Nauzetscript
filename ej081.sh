#!/bin/bash

# Creamos la funcion la cual obtiene el primer parametro para luego en el llamado indicar el nombre

saludar() {
    local nombre="$1"
    echo "¡Hola $nombre, que tengas un excelente día!"
}


saludar "Carlos"
saludar "Maria"
saludar "Nauzet"
