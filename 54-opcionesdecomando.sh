#!/bin/bash
# Script 54: Procesar opciones pasadas como primer parámetro mediante case

opcion="$1"

case "$opcion" in
    -f)
        echo "Fecha actual: $(date)"
        ;;
    -u)
        echo "Usuario actual: $(whoami)"
        ;;
    -d)
        echo "Directorio actual: $(pwd)"
        ;;
    -h)
        echo "Uso: bash $0 [-f | -u | -d | -h]"
        echo "  -f  Muestra la fecha y hora actuales"
        echo "  -u  Muestra el usuario actual"
        echo "  -d  Muestra el directorio actual"
        echo "  -h  Muestra esta ayuda"
        ;;
    *)
        echo "Error: Opción no válida '$opcion'. Usa -h para ver la ayuda." >&2
        exit 1
        ;;
esac
