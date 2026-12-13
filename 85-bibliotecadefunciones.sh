#!/bin/bash
# Biblioteca auxiliar de funciones reutilizables

linea() {
    local longitud="${1:-40}"
    local caracter="${2:--}"
    local i=1
    local salida=""

    while [ "$i" -le "$longitud" ]; do
        salida="${salida}${caracter}"
        i=$((i + 1))
    done

    echo "$salida"
}

cabecera() {
    local titulo="$1"
    linea 40 "="
    echo "   $titulo"
    linea 40 "="
}
