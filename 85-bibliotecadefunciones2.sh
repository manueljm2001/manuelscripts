#!/bin/bash
# Script 85: Cargar funciones externas mediante source

source ./bibliotecadefunciones.sh

cabecera "INFORME DE SESIÓN"
echo "Usuario: $(whoami)"
echo "Equipo: $(hostname)"
linea 40 "-"
echo "Proceso finalizado."
