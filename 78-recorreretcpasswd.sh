#!/bin/bash
# Script 78: Leer /etc/passwd con IFS=: y mostrar usuario y shell en columnas

while IFS=: read -r usuario _ _ _ _ _ shell; do
    printf "El usuario %-20s usa la shell %s\n" "$usuario" "$shell"
done < /etc/passwd
