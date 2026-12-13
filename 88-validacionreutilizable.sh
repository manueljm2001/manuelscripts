#!/bin/bash
# Script 88: Validación de números enteros con expresión regular antes de operar

validar_numero() {
    local dato="$1"
    if [[ "$dato" =~ ^-?[0-9]+$ ]]; then
        return 0
    else
        return 1
    fi
}

echo -n "Introduce el primer número entero: "
read num1

echo -n "Introduce el segundo número entero: "
read num2

if ! validar_numero "$num1"; then
    echo "Error: '$num1' no es un número entero válido." >&2
    exit 1
fi

if ! validar_numero "$num2"; then
    echo "Error: '$num2' no es un número entero válido." >&2
    exit 1
fi

echo "Suma: $((num1 + num2))"
echo "Resta: $((num1 - num2))"
echo "Multiplicación: $((num1 * num2))"
