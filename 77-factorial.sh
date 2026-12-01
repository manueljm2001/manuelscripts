#!/bin/bash
# Script 77: Calcular el factorial de un número con bucle while

echo -n "Introduce un número entero no negativo: "
read n

if [ "$n" -lt 0 ]; then
    echo "Error: El factorial no está definido para números negativos." >&2
    exit 1
fi

factorial=1
contador=1

while [ "$contador" -le "$n" ]; do
    factorial=$((factorial * contador))
    contador=$((contador + 1))
done

echo "El factorial de $n ($n!) es: $factorial"
