#!/bin/bash
# Script 67: Sumar los enteros desde 1 hasta N con bucle while

echo -n "Introduce un número entero positivo N: "
read n

actual=1
suma=0

while [ "$actual" -le "$n" ]; do
    suma=$((suma + actual))
    actual=$((actual + 1))
done

echo "La suma de los números del 1 al $n es: $suma"
