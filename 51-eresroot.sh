#!/bin/bash
# Script 51: Comprobar si el usuario actual es root (UID 0)

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Este script requiere privilegios de root para ejecutarse." >&2
    exit 1
fi

echo "Correcto: Se está ejecutando con privilegios de root."
