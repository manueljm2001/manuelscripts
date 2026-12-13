#!/bin/bash
# Script 81: Declaración y llamada a una función con parámetro

saludar() {
    local nombre="$1"
    echo "¡Hola, $nombre! Bienvenido al script."
}

saludar "Ana"
saludar "Carlos"
saludar "Elena"
