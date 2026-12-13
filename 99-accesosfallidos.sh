#!/bin/bash
# Script 99: Top 5 de usuarios e IPs con intentos fallidos de acceso en auth.log

archivo_log="${1:-/var/log/auth.log}"

if [ ! -f "$archivo_log" ]; then
    echo "Error: No se puede acceder o no existe el fichero de log '$archivo_log'." >&2
    exit 1
fi

echo "=== Analizando intentos fallidos en: $archivo_log ==="
echo ""
echo "--- Top 5 usuarios con más intentos fallidos ---"
grep -iE "failed password|authentication failure|invalid user" "$archivo_log" \
    | awk '{
        for (i=1; i<=NF; i++) {
            if ($i == "user" && (i+1) <= NF) {
                print $(i+1)
                break
            }
        }
    }' \
    | grep -v "^for$" \
    | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "--- Top 5 IPs con más intentos fallidos ---"
grep -iE "failed password|authentication failure|invalid user" "$archivo_log" \
    | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' \
    | sort | uniq -c | sort -nr | head -n 5
