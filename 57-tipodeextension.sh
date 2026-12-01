#!/bin/bash
# Script 57: Clasificar un fichero según su extensión mediante case

if [ $# -eq 0 ]; then
    echo "Sintaxis correcta: bash $0 <nombre_fichero>" >&2
    exit 1
fi

fichero="$1"

case "$fichero" in
    *.txt)
        echo "El fichero '$fichero' es un archivo de TEXTO (.txt)."
        ;;
    *.sh)
        echo "El fichero '$fichero' es un SCRIPT de shell (.sh)."
        ;;
    *.jpg|*.png)
        echo "El fichero '$fichero' es una IMAGEN (.jpg/.png)."
        ;;
    *)
        echo "El fichero '$fichero' tiene un tipo DESCONOCIDO."
        ;;
esac
