#!/bin/bash
# Script 98: Configurar carpeta compartida por Samba para toda la red (requiere root)

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Este script debe ejecutarse como root." >&2
    exit 1
fi

if ! command -v smbd &>/dev/null; then
    echo "Samba no está instalado. Procediendo con la instalación..."
    apt-get update && apt-get install -y samba
    if [ $? -ne 0 ]; then
        echo "Error: No se pudo instalar Samba." >&2
        exit 1
    fi
fi

echo -n "Introduce el nombre de la carpeta a compartir: "
read nombre_carpeta

if [ -z "$nombre_carpeta" ]; then
    echo "Error: El nombre de la carpeta no puede estar vacío." >&2
    exit 1
fi

ruta_compartida="/srv/samba/${nombre_carpeta}"
mkdir -p "$ruta_compartida"
chmod -R 0777 "$ruta_compartida"

archivo_smb="/etc/samba/smb.conf"

if grep -q "^\[${nombre_carpeta}\]" "$archivo_smb" 2>/dev/null; then
    echo "Aviso: La sección [${nombre_carpeta}] ya existe en $archivo_smb."
else
    cat << EOF >> "$archivo_smb"

[${nombre_carpeta}]
   path = ${ruta_compartida}
   browseable = yes
   read only = no
   guest ok = yes
   public = yes
   create mask = 0777
   directory mask = 0777
EOF
    echo "Sección [${nombre_carpeta}] añadida a $archivo_smb."
fi

systemctl restart smbd
if systemctl is-active --quiet smbd; then
    echo "Carpeta '$ruta_compartida' compartida por Samba y servicio smbd reiniciado."
else
    echo "Error al reiniciar el servicio smbd." >&2
    exit 1
fi
