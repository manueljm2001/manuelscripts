#!/bin/bash
# Script 94: Generación de informe completo del estado del sistema

nombre_host=$(hostname -s)
fecha_hoy=$(date "+%Y-%m-%d")
archivo_informe="informe_${nombre_host}_${fecha_hoy}.txt"

sistema_operativo=$(grep -E '^PRETTY_NAME=' /etc/os-release 2>/dev/null | cut -d= -f2- | tr -d '"')
if [ -z "$sistema_operativo" ]; then
    sistema_operativo=$(uname -o)
fi

kernel_actual=$(uname -r)
ip_principal=$(hostname -I 2>/dev/null | awk '{print $1}')
tiempo_encendido=$(uptime -p 2>/dev/null || uptime)

{
    echo "========================================================"
    echo "           INFORME DEL SISTEMA - ${nombre_host}"
    echo "========================================================"
    echo "Fecha de generación: $(date)"
    echo "Sistema Operativo:   $sistema_operativo"
    echo "Kernel:              $kernel_actual"
    echo "Dirección IP:        ${ip_principal:-No disponible}"
    echo "Uptime:              $tiempo_encendido"
    echo ""
    echo "--- ESPACIO EN DISCO (df -h) ---"
    df -h
    echo ""
    echo "--- MEMORIA RAM Y SWAP (free -h) ---"
    free -h
    echo ""
    echo "--- TOP 5 PROCESOS POR CONSUMO DE CPU ---"
    ps aux --sort=-%cpu | head -n 6
    echo "========================================================"
} > "$archivo_informe"

echo "Informe generado correctamente en: $archivo_informe"
