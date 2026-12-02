#!/bin/bash

#Reañozamos un ping a internet bloqueando la salida del mensaje y juardando el resultado de del mensaje (exit0 o exit 1) en la variable estado usnado el #? que obtiene los estados de salida de comandos

ping -c 1 8.8.8.8 >/dev/null 2>&1
estado=$?

if [ $estado -eq 0 ]; then
    echo "Conexión a Internet: CORRECTA"
else
    echo "Conexión a Internet: SIN CONEXIÓN (Código $estado)"
fi
