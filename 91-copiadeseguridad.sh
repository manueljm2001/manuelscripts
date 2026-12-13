#!/bin/bash
# Script 91: Copia de seguridad comprimida con rotación automática a 7 días

if [ $# -eq 0 ]; then
    echo "Error: Debes indicar la carpeta a respaldar." >&2
    echo "Uso: bash $0 <ruta_carpeta>" >&2
    exit 1
fi

carpeta_origen="$1"

if [ ! -d "$carpeta_origen" ]; then
    echo "Error: '$carpeta_origen' no es un directorio válido." >&2
    exit 1
fi

destino_dir="$HOME/backups"
mkdir -p "$destino_dir"

nombre_base=$(basename "$carpeta_origen")
fecha_hoy=$(date "+%Y-%m-%d")
archivo_backup="${destino_dir}/${nombre_base}_${fecha_hoy}.tar.gz"

tar -czf "$archivo_backup" -C "$(dirname "$carpeta_origen")" "$nombre_base"
echo "Copia de seguridad creada en: $archivo_backup"

# Eliminar ficheros .tar.gz en ~/backups con más de 7 días de antigüedad
find "$destino_dir" -maxdepth 1 -type f -name "*.tar.gz" -mtime +7 -delete
echo "Limpieza completada (backups con más de 7 días eliminados)."
