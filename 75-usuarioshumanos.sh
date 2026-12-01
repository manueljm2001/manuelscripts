#!/bin/bash
# Script 75: Mostrar usuarios con UID mayor o igual a 1000 desde /etc/passwd

echo "=== Usuarios humanos (UID mayor o igual a 1000) ==="

while IFS=: read -r usuario _ uid _; do
    if [ "$uid" -ge 1000 ] 2>/dev/null; then
        echo "Usuario: $usuario | UID: $uid"
    fi
done < /etc/passwd
