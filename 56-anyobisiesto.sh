#!/bin/bash
# Script 56: Determinar si un año es bisiesto mediante operadores aritméticos y lógicos

echo -n "Introduce un año: "
read anio

if [ $((anio % 400)) -eq 0 ] || { [ $((anio % 4)) -eq 0 ] && [ $((anio % 100)) -ne 0 ]; }; then
    echo "El año $anio ES bisiesto."
else
    echo "El año $anio NO es bisiesto."
fi
