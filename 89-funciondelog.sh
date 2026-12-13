#!/bin/bash
# Script 89: Función de registro (log) con marca de tiempo en actividad.log

ARCHIVO_LOG="actividad.log"

log_msg() {
    local mensaje="$1"
    local fecha_hora
    fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$fecha_hora] $mensaje" >> "$ARCHIVO_LOG"
}

log_msg "Inicio de la ejecución del script."
echo "Preparando comprobaciones..."
log_msg "Comprobando usuario actual: $(whoami)."
echo "Comprobando directorio de trabajo..."
log_msg "Directorio actual: $(pwd)."
log_msg "Fin de la ejecución del script."

echo "Registro guardado en '$ARCHIVO_LOG':"
cat "$ARCHIVO_LOG"
