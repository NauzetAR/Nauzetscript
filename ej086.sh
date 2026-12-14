#!/bin/bash

# Indicamos una variable global para luego dentro de la función marcar otra con el mismo nombre local y demostrar la diferencia

var="Global (Fuera de la función)"

demostracion() {
    local var="Local (Dentro de la función)"
	echo "Variable dentro de función = $var"
}

echo "Antes (Global)  var = $var"
echo ""
demostracion 
echo ""
echo "Despues (Local) var = $var"
