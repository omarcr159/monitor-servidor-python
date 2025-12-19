#!/bin/bash
echo "--- INICIANDO MODELO PRO ---"
# Guarda la fecha en una variable
FECHA=$(date)

echo "Generando reporte el día: $FECHA"

# Guarda el uso de disco Y la memoria RAM en el archivo
echo "Reporte del $FECHA" > reporte_infraestructura.txt
echo "----------------" >> reporte_infraestructura.txt
echo "USO DE DISCO:" >> reporte_infraestructura.txt
df -h | grep "/$" >> reporte_infraestructura.txt
echo "MEMORIA RAM:" >> reporte_infraestructura.txt
free -h >> reporte_infraestructura.txt

echo "¡Reporte actualizado con éxito!"#!/bin/bash
# Mi primer modelo de automatización en DevOps

echo "Iniciando proceso..."
sleep 2

# Esto crea un reporte de salud del sistema
echo "Generando reporte de sistema..."
df -h > reporte_infraestructura.txt

echo "El modelo ha finalizado con éxito."
echo "Se ha creado un archivo llamado reporte_infraestructura.txt"
