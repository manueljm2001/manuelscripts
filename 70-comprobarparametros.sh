#!/bin/bash
# Script 70: Comprobar cada parámetro recibido con for y "$@"

if [ $# -eq 0 ]; then
    echo "No se recibieron parámetros. Uso: bash $0 <param1> [param2 ...]" >&2
    exit 1
fi

for param in "$@"; do
    if [ -f "$param" ]; then
        echo "'$param' ES un fichero existente."
    else
        echo "'$param' NO es un fichero existente."
    fi
done
