#!/bin/bash
# Script 84: Reutilización de una función para comprobar existencia y tipo de ruta

comprobar_fichero() {
    local ruta="$1"

    if [ -f "$ruta" ]; then
        echo "'$ruta' existe y es un FICHERO regular."
    elif [ -d "$ruta" ]; then
        echo "'$ruta' existe y es un DIRECTORIO."
    elif [ -e "$ruta" ]; then
        echo "'$ruta' existe (otro tipo de archivo especial)."
    else
        echo "'$ruta' NO existe."
    fi
}

comprobar_fichero "/etc/passwd"
comprobar_fichero "/tmp"
comprobar_fichero "/ruta/que/no/existe_12345.txt"
