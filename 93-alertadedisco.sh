#!/bin/bash
# Script 93: Revisión del porcentaje de uso de particiones y registro de alertas

umbral="${1:-80}"
archivo_log="$HOME/alerta_disco.log"

if ! [[ "$umbral" =~ ^[0-9]+$ ]]; then
    echo "Error: El umbral debe ser un número entero (por defecto 80)." >&2
    exit 1
fi

echo "Revisando particiones con umbral de alerta del ${umbral}%..."

# Filtramos sistemas de ficheros reales excluyendo pseudo-sistemas habituales
df -hP | grep -vE '^Filesystem|tmpfs|devtmpfs|overlay|udev|squashfs' | while read -r _ tamano _ uso porc punto_montaje; do
    valor_uso="${porc%%%}"

    if [ "$valor_uso" -gt "$umbral" ] 2>/dev/null; then
        fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")
        mensaje="[$fecha_hora] ALERTA: Partición '$punto_montaje' al ${porc} (${uso}/${tamano}) supera el ${umbral}%."
        echo "$mensaje"
        echo "$mensaje" >> "$archivo_log"
    fi
done
