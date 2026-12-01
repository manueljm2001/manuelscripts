#!/bin/bash
# Script 62: Tabla de multiplicar del 1 al 10

echo -n "Introduce un número: "
read numero

echo "=== Tabla del $numero ==="
for i in $(seq 1 10); do
    echo "$numero x $i = $((numero * i))"
done
