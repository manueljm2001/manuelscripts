#!/bin/bash
# Script 79: Tomar 3 muestras con uptime cada 5 segundos y guardarlas en monitor.log

> monitor.log

for muestra in $(seq 1 3); do
    hora=$(date "+%H:%M:%S")
    carga=$(uptime)
    echo "[$hora] Muestra $muestra: $carga" >> monitor.log

    if [ "$muestra" -lt 3 ]; then
        sleep 5
    fi
done

echo "=== Contenido de monitor.log ==="
cat monitor.log
