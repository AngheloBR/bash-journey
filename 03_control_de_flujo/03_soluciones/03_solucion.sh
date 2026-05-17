#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

USUARIO_CORRECTO="anghelo"
PASSWORD_CORRECTO="linux123"
MAX_INTENTOS=3
intento=0

while [[ "$intento" -lt "$MAX_INTENTOS" ]]; do
    (( intento++ ))
    restantes=$(( MAX_INTENTOS - intento ))

    read -rp "Usuario: " usuario
    read -rsp "Password: " password
    echo ""

    if [[ "$usuario" == "$USUARIO_CORRECTO" && "$password" == "$PASSWORD_CORRECTO" ]]; then
        echo "Acceso concedido. Bienvenido, $usuario."
        exit 0
    else
        if [[ "$intento" -lt "$MAX_INTENTOS" ]]; then
            echo "Credenciales incorrectas. Intentos restantes: $restantes"
        fi
    fi
done

echo "Acceso bloqueado."
exit 1
