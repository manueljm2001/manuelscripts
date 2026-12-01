#!/bin/bash
# Script 66: Leer un fichero línea a línea y numerarlo manualmente

echo -n "Introduce la ruta del fichero: "
read fichero

if [ ! -f "$fichero" ]; then
    echo "Error: El fichero '$fichero' no existe." >&2
    exit 1
fi

contador=1
while IFS= read -r linea; do
    echo "$contador: $linea"
    contador=$((contador + 1))
done < "$fichero"
