#!/bin/bash
# Script 71: Juego de adivinar un número entre 1 y 100 usando $RANDOM

objetivo=$(( (RANDOM % 100) + 1 ))
intento=0

echo "He pensado un número del 1 al 100. ¡Intenta adivinarlo!"

while [ "$intento" -ne "$objetivo" ]; do
    echo -n "Introduce tu número: "
    read intento

    if [ "$intento" -lt "$objetivo" ]; then
        echo "El número buscado es MAYOR."
    elif [ "$intento" -gt "$objetivo" ]; then
        echo "El número buscado es MENOR."
    else
        echo "¡Has acertado! El número era el $objetivo."
    fi
done
