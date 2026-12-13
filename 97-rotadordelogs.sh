#!/bin/bash
# Script 97: Rotación de ficheros .log según tamaño máximo en KB

if [ $# -lt 2 ]; then
    echo "Error: Debes indicar la carpeta y el tamaño máximo en KB." >&2
    echo "Uso: bash $0 <carpeta_logs> <tamano_max_kb>" >&2
    exit 1
fi

carpeta_logs="$1"
max_kb="$2"

if [ ! -d "$carpeta_logs" ]; then
    echo "Error: '$carpeta_logs' no es un directorio válido." >&2
    exit 1
fi

if ! [[ "$max_kb" =~ ^[0-9]+$ ]]; then
    echo "Error: El tamaño máximo debe ser un número entero en KB." >&2
    exit 1
fi

carpeta_antiguos="${carpeta_logs}/antiguos"
fecha_hoy=$(date "+%Y-%m-%d_%H%M%S")

for archivo in "${carpeta_logs}"/*.log; do
    if [ ! -f "$archivo" ]; then
        continue
    fi

    tamano_bytes=$(stat -c %s "$archivo")
    tamano_kb=$((tamano_bytes / 1024))

    if [ "$tamano_kb" -gt "$max_kb" ]; then
        mkdir -p "$carpeta_antiguos"
        nombre_log=$(basename "$archivo")
        destino_gz="${carpeta_antiguos}/${nombre_log}_${fecha_hoy}.gz"

        gzip -c "$archivo" > "$destino_gz"
        : > "$archivo"
        echo "Rotado '$nombre_log' (${tamano_kb} KB > ${max_kb} KB) -> '$destino_gz' y vaciado."
    fi
done
