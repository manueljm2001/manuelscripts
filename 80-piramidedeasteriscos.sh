#!/bin/bash
# Script 80: Dibujar una pirámide de asteriscos de altura N con bucles anidados

echo -n "Introduce la altura N de la pirámide: "
read n

if [ "$n" -le 0 ]; then
    echo "Error: La altura debe ser un número mayor que 0." >&2
    exit 1
fi

for fila in $(seq 1 "$n"); do
    espacios=$((n - fila))
    asteriscos=$((2 * fila - 1))

    for s in $(seq 1 "$espacios"); do
        echo -n " "
    done

    for a in $(seq 1 "$asteriscos"); do
        echo -n "*"
    done

    echo ""
done
