import os
from datetime import datetime

# Función para escribir en nuestro historial
def registrar_evento(mensaje):
    fecha_hora = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    with open("historial_bot.txt", "a") as archivo:
        archivo.write(f"[{fecha_hora}] {mensaje}\n")

print("--- EJECUTANDO VIGILANCIA DE OMAR ---")

# Revisamos el servidor Nginx
status = os.system("service nginx status > /dev/null 2>&1")

if status == 0:
    print("✅ Todo funcionando.")
    registrar_evento("STATUS: OK - El servidor está arriba.")
else:
    print("⚠️ SERVIDOR CAÍDO. Reiniciando...")
    os.system("sudo service nginx start")
    registrar_evento("ALERTA: El servidor estaba caído. Se reinició automáticamente.")
    print("✅ Reparación completada.")
