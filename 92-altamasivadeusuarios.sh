#!/bin/bash
# Script 92: Alta masiva de usuarios desde un fichero usuario:grupo (requiere root)

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Este script debe ejecutarse como root." >&2
    exit 1
fi

if [ $# -eq 0 ]; then
    echo "Error: Debes indicar el fichero de entrada." >&2
    echo "Uso: bash $0 <fichero_usuarios>" >&2
    exit 1
fi

fichero_entrada="$1"

if [ ! -f "$fichero_entrada" ]; then
    echo "Error: El fichero '$fichero_entrada' no existe." >&2
    exit 1
fi

creados=0
omitidos=0
errores=0

while IFS=: read -r usuario grupo; do
    # Ignorar líneas vacías o comentarios
    if [ -z "$usuario" ] || [[ "$usuario" =~ ^# ]]; then
        continue
    fi

    if id "$usuario" &>/dev/null; then
        echo "[OMITIDO] El usuario '$usuario' ya existe."
        omitidos=$((omitidos + 1))
        continue
    fi

    if [ -n "$grupo" ] && ! getent group "$grupo" &>/dev/null; then
        groupadd "$grupo"
        echo "  -> Grupo '$grupo' creado."
    fi

    if [ -n "$grupo" ]; then
        useradd -m -g "$grupo" "$usuario"
    else
        useradd -m "$usuario"
    fi

    if [ $? -eq 0 ]; then
        echo "[CREADO] Usuario '$usuario' (grupo: '${grupo:-por defecto}')."
        creados=$((creados + 1))
    else
        echo "[ERROR] No se pudo crear el usuario '$usuario'." >&2
        errores=$((errores + 1))
    fi
done < "$fichero_entrada"

echo ""
echo "=== RESUMEN DE ALTA MASIVA ==="
echo "Usuarios creados:  $creados"
echo "Usuarios omitidos: $omitidos"
echo "Errores:           $errores"
