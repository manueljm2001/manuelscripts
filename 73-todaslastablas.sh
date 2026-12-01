#!/bin/bash
# Script 73: Tablas de multiplicar del 1 al 10 con bucles for anidados

for tabla in $(seq 1 10); do
    echo "=== Tabla del $tabla ==="
    for mult in $(seq 1 10); do
        echo "$tabla x $mult = $((tabla * mult))"
    done
    echo "----------------------------------------"
done
