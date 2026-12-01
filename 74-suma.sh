#!/bin/bash
# Script 74: Sumar números positivos usando continue y break

suma=0
num=1

echo "Introduce números (0 para terminar, negativos se ignoran):"

while [ "$num" -ne 0 ]; do
    echo -n "Número: "
    read num

    if [ "$num" -eq 0 ]; then
        break
    fi

    if [ "$num" -lt 0 ]; then
        continue
    fi

    suma=$((suma + num))
done

echo "Suma total de los números positivos: $suma"
