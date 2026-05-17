#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Leer y escribir archivos
# =============================================================================

# INSTRUCCIONES:
# Crea un script que haga lo siguiente:
#
# 1. Crea un archivo /tmp/mis_distros.txt con estas distros (una por línea):
#    Arch, CachyOS, Kali, Ubuntu, Debian, Fedora, NixOS, Parrot, Manjaro
#
# 2. Lee el archivo con while read e imprime cada línea numerada:
#    1. Arch
#    2. CachyOS
#    ...
#
# 3. Agrega al final del archivo estas dos líneas:
#    "# Favorita:"
#    "CachyOS"
#
# 4. Crea un segundo archivo /tmp/resumen.txt usando heredoc con:
#    - Fecha actual
#    - Total de distros (usa wc -l sobre el archivo)
#    - Las últimas 3 líneas del archivo (usa tail)
#
# 5. Muestra el contenido de /tmp/resumen.txt
#
# 6. Al final elimina ambos archivos temporales.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
