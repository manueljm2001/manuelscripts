#!/bin/bash
# Script 90: Menú interactivo modular con funciones (sin usar while true)

mostrar_fecha() {
    echo "=== Fecha y hora actuales ==="
    date
}

mostrar_disco() {
    echo "=== Espacio en disco ==="
    df -h
}

mostrar_usuarios() {
    echo "=== Usuarios conectados ==="
    who
}

opcion=""

while [ "$opcion" != "0" ]; do
    echo ""
    echo "====== MENÚ DE ADMINISTRACIÓN ======"
    echo "1) Mostrar fecha y hora"
    echo "2) Mostrar espacio en disco"
    echo "3) Mostrar usuarios conectados"
    echo "0) Salir"
    echo -n "Selecciona una opción: "
    read opcion

    case "$opcion" in
        1)
            mostrar_fecha
            ;;
        2)
            mostrar_disco
            ;;
        3)
            mostrar_usuarios
            ;;
        0)
            echo "Saliendo del menú..."
            ;;
        *)
            echo "Opción no válida. Elige entre 0, 1, 2 o 3."
            ;;
    esac
done
