#!/bin/bash
# Script 64: Mostrar nombre y tamaño en bytes de los ficheros regulares del directorio actual

for fichero in *; do
    if [ -f "$fichero" ]; then
        tamano=$(stat -c %s "$fichero")
        echo "$fichero ocupa $tamano bytes"
    fi
done
