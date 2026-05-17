#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script completo de producción
# =============================================================================

# INSTRUCCIONES:
# Crea un script "deploy.sh" que simule un proceso de deploy con estas fases:
#
# Uso: ./deploy.sh -e <entorno> -b <rama> [-v] [-d]
#   -e <entorno>   Entorno destino: dev, staging, prod
#   -b <rama>      Rama de git a deployar
#   -v             Verbose
#   -d             Dry-run (muestra qué haría sin ejecutar)
#   -h             Ayuda
#
# Fases del deploy (cada una es una función):
#   1. validar_entorno     → verifica que -e sea dev/staging/prod
#   2. verificar_rama      → verifica que -b no esté vacío
#   3. backup_config       → "creando backup..." + sleep 0.5
#   4. detener_servicio    → "deteniendo servicio..." + sleep 0.3
#   5. actualizar_codigo   → "actualizando desde rama $RAMA..." + sleep 0.8
#   6. reiniciar_servicio  → "reiniciando servicio..." + sleep 0.3
#   7. verificar_salud     → "verificando health check..." + sleep 0.5
#                             retorna 0 (éxito) siempre, excepto si entorno=prod
#                             y rama=broken → simula fallo
#
# Con -d (dry-run): cada función imprime "[dry-run] fase X" sin ejecutar nada
# Con -v (verbose): imprime timestamps y detalles extra
# Si alguna fase falla: rollback() que imprime "[ROLLBACK] revirtiendo..." y exit 1
# trap EXIT para limpieza
#
# El script debe verse profesional con colores y separadores.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
