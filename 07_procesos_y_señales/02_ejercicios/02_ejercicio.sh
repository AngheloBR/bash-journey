#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — trap y limpieza
# =============================================================================

# INSTRUCCIONES:
# Crea un script que simule una operación larga con manejo correcto de señales.
#
# El script debe:
#
# 1. Crear 3 archivos temporales al inicio:
#    /tmp/op_data_$$.txt
#    /tmp/op_lock_$$.txt
#    /tmp/op_log_$$.txt
#
# 2. Tener una función limpiar() que:
#    - Imprima "[limpieza] Eliminando archivos temporales..."
#    - Elimine los 3 archivos
#    - Imprima "[limpieza] Hecho."
#
# 3. Registrar trap limpiar EXIT
#    Registrar trap para INT que imprima "Interrumpido por usuario" y haga exit 1
#
# 4. Simular una operación con un loop de 10 iteraciones:
#    - Cada iteración escribe en el log: "Paso X/10 completado"
#    - Imprime el progreso en pantalla
#    - sleep 0.5 entre cada paso
#
# 5. Al terminar el loop, imprimir "Operación completada exitosamente."
#
# Prueba interrumpiendo con Ctrl+C a mitad — el trap debe limpiar igual.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
