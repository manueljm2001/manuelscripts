#!/bin/bash
# Script 82: Función que devuelve un valor mediante echo y se captura con $( )

suma() {
    local num1="$1"
    local num2="$2"
    echo $((num1 + num2))
}

echo -n "Introduce el primer número: "
read a
echo -n "Introduce el segundo número: "
read b

resultado=$(suma "$a" "$b")
echo "La suma de $a y $b es: $resultado"
