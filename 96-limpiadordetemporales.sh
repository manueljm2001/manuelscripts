#!/bin/bash
# Script 96: Buscar, calcular espacio y eliminar ficheros temporales (*.tmp y *~) previa confirmación

if [ $# -eq 0 ]; then
    echo "Error: Debes indicar una ruta donde buscar." >&2
    echo "Uso: bash $0 <ruta_directorio>" >&2
    exit 1
fi

ruta_busqueda="$1"

if [ ! -d "$ruta_busqueda" ]; then
    echo "Error: '$ruta_busqueda' no es un directorio válido." >&2
    exit 1
fi

cantidad=$(find "$ruta_busqueda" -type f \( -name "*.tmp" -o -name "*~" \) 2>/dev/null | wc -l)

if [ "$cantidad" -eq 0 ]; then
    echo "No se encontraron ficheros temporales (*.tmp o *~) en '$ruta_busqueda'."
    exit 0
fi

bytes_totales=$(find "$ruta_busqueda" -type f \( -name "*.tmp" -o -name "*~" \) -exec stat -c %s {} + 2>/dev/null | awk '{sum += $1} END {print sum+0}')

echo "Ficheros temporales encontrados: $cantidad"
echo "Espacio total ocupado:         $bytes_totales bytes"
echo -n "¿Deseas eliminar estos ficheros? (s/n): "
read confirmacion

if [ "$confirmacion" = "s" ] || [ "$confirmacion" = "S" ]; then
    find "$ruta_busqueda" -type f \( -name "*.tmp" -o -name "*~" \) -delete
    echo "Ficheros temporales eliminados correctamente."
else
    echo "Operación cancelada. No se ha borrado ningún fichero."
fi
