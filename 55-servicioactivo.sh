#!/bin/bash
# Script 55: Comprobar el estado de un servicio con systemctl is-active

if [ $# -eq 0 ]; then
    echo "Sintaxis correcta: bash $0 <nombre_servicio>" >&2
    exit 1
fi

servicio="$1"

if systemctl is-active --quiet "$servicio"; then
    echo "El servicio '$servicio' está ACTIVO y en ejecución."
else
    echo "El servicio '$servicio' NO está activo (estado: $(systemctl is-active "$servicio" 2>/dev/null || echo "inactivo/desconocido"))."
fi
