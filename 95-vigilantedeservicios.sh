#!/bin/bash
# Script 95: Vigilante de servicios systemd con registro en /var/log/vigilante.log

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Este script requiere privilegios de root." >&2
    exit 1
fi

if [ $# -eq 0 ]; then
    echo "Error: Debes indicar el nombre del servicio." >&2
    echo "Uso: bash $0 <nombre_servicio>" >&2
    exit 1
fi

servicio="$1"
log_vigilante="/var/log/vigilante.log"

registrar_evento() {
    local texto="$1"
    local marca_tiempo
    marca_tiempo=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$marca_tiempo] $texto" >> "$log_vigilante"
    echo "$texto"
}

if systemctl is-active --quiet "$servicio"; then
    registrar_evento "OK: El servicio '$servicio' está activo."
else
    registrar_evento "AVISO: El servicio '$servicio' está caído. Intentando reiniciar..."
    systemctl restart "$servicio"

    if systemctl is-active --quiet "$servicio"; then
        registrar_evento "RECUPERADO: El servicio '$servicio' se ha reiniciado correctamente."
    else
        registrar_evento "FALLO: No se ha podido iniciar el servicio '$servicio'." >&2
    fi
fi
