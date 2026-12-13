#!/bin/bash
# Script 86: Diferencia entre variable global y variable local en funciones

variable_global="Valor global inicial"
variable_compartida="Valor original fuera"

probar_variables() {
    local variable_local="Valor solo dentro de la función"
    local variable_compartida="Valor temporal local"

    echo "  [Dentro de la función] variable_global: '$variable_global'"
    echo "  [Dentro de la función] variable_local: '$variable_local'"
    echo "  [Dentro de la función] variable_compartida (local): '$variable_compartida'"
}

echo "[Antes de la llamada] variable_global: '$variable_global'"
echo "[Antes de la llamada] variable_compartida: '$variable_compartida'"

probar_variables

echo "[Después de la llamada] variable_global: '$variable_global'"
echo "[Después de la llamada] variable_compartida: '$variable_compartida'"
echo "[Después de la llamada] variable_local: '$variable_local'"
