#!/bin/bash
# Script 60: Mini calculadora con case y control de división por cero

echo -n "Introduce el primer número: "
read num1

echo -n "Introduce el segundo número: "
read num2

echo -n "Introduce la operación (+, -, x, /): "
read operacion

case "$operacion" in
    +)
        echo "Resultado: $((num1 + num2))"
        ;;
    -)
        echo "Resultado: $((num1 - num2))"
        ;;
    x)
        echo "Resultado: $((num1 * num2))"
        ;;
    /)
        if [ "$num2" -eq 0 ]; then
            echo "Error: No se puede dividir entre cero." >&2
            exit 1
        fi
        echo "Resultado (división entera): $((num1 / num2))"
        ;;
    *)
        echo "Error: Operación '$operacion' no válida. Usa +, -, x o /." >&2
        exit 1
        ;;
esac
