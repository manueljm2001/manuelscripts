#!/bin/bash
# Script 69: Menú interactivo con while y case sin usar while true

opcion=""

while [ "$opcion" != "0" ]; do
    echo ""
    echo "=== MENÚ PRINCIPAL ==="
    echo "1) Fecha"
    echo "2) Usuarios conectados"
    echo "3) Directorio actual"
    echo "0) Salir"
    echo -n "Elige una opción: "
    read opcion

    case "$opcion" in
        1)
            echo "Fecha actual: $(date)"
            ;;
        2)
            echo "Usuarios conectados:"
            who
            ;;
        3)
            echo "Directorio actual: $(pwd)"
            ;;
        0)
            echo "Saliendo del programa..."
            ;;
        *)
            echo "Opción no válida. Selecciona 1, 2, 3 o 0."
            ;;
    esac
done
