#!/bin/bash
# Script 58: Comprobar si una edad está dentro del rango laboral (16 a 67 incluidos)

echo -n "Introduce tu edad: "
read edad

if [ "$edad" -ge 16 ] && [ "$edad" -le 67 ]; then
    echo "Con $edad años estás en EDAD LABORAL (entre 16 y 67 años)."
else
    echo "Con $edad años NO estás en edad laboral."
fi
