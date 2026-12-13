#!/bin/bash
# Script 100 (gestor.sh): Menú modular con funciones para utilidades del sistema

buscar_y_contar_vocales() {
    local patron_fichero=""
    local fichero_encontrado=""
    local total_vocales=0

    echo -n "Introduce el nombre o patrón del fichero a buscar: "
    read patron_fichero

    if [ -z "$patron_fichero" ]; then
        echo "Error: Debes indicar un nombre de fichero."
        return
    fi

    # Buscamos la primera coincidencia en el sistema ocultando errores de permisos
    fichero_encontrado=$(find / -name "$patron_fichero" -type f 2>/dev/null | head -n 1)

    if [ -z "$fichero_encontrado" ]; then
        echo "No se encontró ningún fichero llamado '$patron_fichero'."
        return
    fi

    total_vocales=$(tr -cd 'aeiouAEIOUáéíóúÁÉÍÓÚ' < "$fichero_encontrado" 2>/dev/null | wc -c)
    echo "Fichero localizado: $fichero_encontrado"
    echo "Total de vocales encontradas: $total_vocales"
}

crear_fichero_con_tamano() {
    local nombre_fichero=""
    local tamano_bytes=""

    echo -n "Nombre del fichero [por defecto: archivo_nuevo.txt]: "
    read nombre_fichero
    nombre_fichero="${nombre_fichero:-archivo_nuevo.txt}"

    echo -n "Tamaño en bytes [por defecto: 1024]: "
    read tamano_bytes
    tamano_bytes="${tamano_bytes:-1024}"

    if ! [[ "$tamano_bytes" =~ ^[0-9]+$ ]]; then
        echo "Error: El tamaño debe ser un número entero positivo."
        return
    fi

    head -c "$tamano_bytes" < /dev/zero > "$nombre_fichero"
    echo "Fichero '$nombre_fichero' creado con un tamaño de $tamano_bytes bytes."
}

gestionar_lista_compra() {
    local archivo_lista="$HOME/lista_compra.txt"
    local producto=""
    local total_elementos=0

    touch "$archivo_lista"

    echo -n "Introduce un producto para añadir a la lista: "
    read producto

    if [ -n "$producto" ]; then
        echo "$producto" >> "$archivo_lista"
    fi

    # Eliminamos líneas vacías, ordenamos sin duplicados y guardamos la lista limpia
    sed -i '/^[[:space:]]*$/d' "$archivo_lista"
    sort -u "$archivo_lista" -o "$archivo_lista"

    total_elementos=$(wc -l < "$archivo_lista")

    echo ""
    echo "=== Lista de la compra (sin duplicados) ==="
    cat -n "$archivo_lista"
    echo "Total de elementos únicos: $total_elementos"
}

opcion_menu=""

while [ "$opcion_menu" != "0" ]; do
    echo ""
    echo "=========================================="
    echo "            GESTOR DE UTILIDADES          "
    echo "=========================================="
    echo "1) Buscar fichero en el sistema y contar vocales"
    echo "2) Crear fichero con nombre y tamaño"
    echo "3) Lista de la compra (sin duplicados)"
    echo "0) Salir"
    echo -n "Selecciona una opción: "
    read opcion_menu

    case "$opcion_menu" in
        1)
            buscar_y_contar_vocales
            ;;
        2)
            crear_fichero_con_tamano
            ;;
        3)
            gestionar_lista_compra
            ;;
        0)
            echo "Saliendo de gestor.sh..."
            ;;
        *)
            echo "Opción no válida. Introduce 1, 2, 3 o 0."
            ;;
    esac
done
