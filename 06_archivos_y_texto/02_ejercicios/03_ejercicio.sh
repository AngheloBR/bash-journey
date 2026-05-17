#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — sed + awk: procesador de CSV
# =============================================================================

# INSTRUCCIONES:
# Crea este archivo CSV en /tmp/usuarios.csv:
#
#   nombre,edad,distro,shell,activo
#   anghelo,21,CachyOS,zsh,si
#   maria,25,Ubuntu,bash,si
#   carlos,19,Fedora,fish,no
#   luis,30,Debian,bash,si
#   sofia,22,Arch,zsh,no
#   pedro,28,Kali,bash,si
#
# Luego realiza estas operaciones:
#
# 1. Con sed: elimina la línea de encabezado e imprime solo los datos
#
# 2. Con awk -F',': imprime una tabla formateada con printf:
#    NOMBRE     EDAD  DISTRO    SHELL
#    anghelo    21    CachyOS   zsh
#    ...
#    (salta la línea de encabezado con NR==1)
#
# 3. Con awk: filtra e imprime solo los usuarios ACTIVOS (campo 5 == "si")
#
# 4. Con awk: calcula e imprime el promedio de edad de todos los usuarios
#
# 5. Con sed: reemplaza todas las ocurrencias de "bash" por "zsh" en el CSV
#    y guarda el resultado en /tmp/usuarios_actualizado.csv
#    Muestra el nuevo archivo.
#
# Al final elimina ambos archivos temporales.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
