#!/bin/bash
# Script 65: Cuenta atrás de 10 a 0 con pausa de un segundo

for i in $(seq 10 -1 0); do
    echo "$i"
    sleep 1
done

echo "¡Despegue!"
