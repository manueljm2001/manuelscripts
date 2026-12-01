#!/bin/bash
# Script 52: Mostrar día de la semana mediante estructura condicional case

echo -n "Introduce un número del 1 al 7: "
read dia

case "$dia" in
    1) echo "Lunes" ;;
    2) echo "Martes" ;;
    3) echo "Miércoles" ;;
    4) echo "Jueves" ;;
    5) echo "Viernes" ;;
    6) echo "Sábado" ;;
    7) echo "Domingo" ;;
    *)
        echo "Error: '$dia' no es un número válido (debe estar entre 1 y 7)." >&2
        exit 1
        ;;
esac
