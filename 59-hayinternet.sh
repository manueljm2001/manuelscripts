#!/bin/bash
# Script 59: Comprobar conectividad a Internet con un único ping y evaluar $?

ping -c 1 8.8.8.8 >/dev/null 2>&1
estado=$?

if [ "$estado" -eq 0 ]; then
    echo "Hay conexión a Internet (código de salida: $estado)."
else
    echo "No hay conexión a Internet (código de salida: $estado)."
fi
