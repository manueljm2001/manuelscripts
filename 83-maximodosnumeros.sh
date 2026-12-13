#!/bin/bash
# Script 83: Función maximo y función es_par con return y comprobación de $?

maximo() {
    local n1="$1"
    local n2="$2"

    if [ "$n1" -gt "$n2" ]; then
        echo "El mayor entre $n1 y $n2 es: $n1"
    elif [ "$n2" -gt "$n1" ]; then
        echo "El mayor entre $n1 y $n2 es: $n2"
    else
        echo "Ambos números son iguales: $n1"
    fi
}

es_par() {
    local num="$1"
    if [ $((num % 2)) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

echo -n "Introduce el primer número: "
read x
echo -n "Introduce el segundo número: "
read y

maximo "$x" "$y"

es_par "$x"
codigo_x=$?
if [ "$codigo_x" -eq 0 ]; then
    echo "El número $x es PAR (código de salida: $codigo_x)."
else
    echo "El número $x es IMPAR (código de salida: $codigo_x)."
fi

es_par "$y"
codigo_y=$?
if [ "$codigo_y" -eq 0 ]; then
    echo "El número $y es PAR (código de salida: $codigo_y)."
else
    echo "El número $y es IMPAR (código de salida: $codigo_y)."
fi
