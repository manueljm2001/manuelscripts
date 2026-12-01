#!/bin/bash
# Script 68: Validar contraseña con until y contar intentos

clave=""
intentos=0

until [ "$clave" = "secreto" ]; do
    echo -n "Introduce la contraseña: "
    read clave
    intentos=$((intentos + 1))

    if [ "$clave" != "secreto" ]; then
        echo "Contraseña incorrecta. Inténtalo de nuevo."
    fi
done

echo "Acceso concedido tras $intentos intento(s)."
