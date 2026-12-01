#!/bin/bash
# Script 76: Añadir el prefijo bak_ a todos los ficheros .txt del directorio actual

for fichero in *.txt; do
    if [ -f "$fichero" ]; then
        mv "$fichero" "bak_$fichero"
        echo "Renombrado: $fichero -> bak_$fichero"
    fi
done
