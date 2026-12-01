#!/bin/bash
# Script 72: Crear ficheros numerados con printf y contar cuántos existen

for i in $(seq 1 10); do
    num_formateado=$(printf "%02d" "$i")
    touch "fich${num_formateado}.txt"
done

creados=$(ls -1 fich[0-9][0-9].txt 2>/dev/null | wc -l)
echo "Se han creado $creados ficheros (fich01.txt a fich10.txt)."
