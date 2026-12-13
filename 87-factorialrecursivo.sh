#!/bin/bash
# Script 87: Cálculo del factorial mediante recursividad

factorial_recursivo() {
    local n="$1"

    if [ "$n" -le 1 ]; then
        echo 1
    else
        local anterior
        anterior=$(factorial_recursivo $((n - 1)))
        echo $((n * anterior))
    fi
}

echo -n "Introduce un número entero no negativo: "
read num

if [ "$num" -lt 0 ]; then
    echo "Error: No existe factorial para números negativos." >&2
    exit 1
fi

resultado=$(factorial_recursivo "$num")
echo "El factorial de $num ($num!) es: $resultado"
