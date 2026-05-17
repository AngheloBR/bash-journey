#!/usr/bin/env bash
# =============================================================================
# 01_flags_getopts.sh
# Flags y getopts — argumentos con opciones
# =============================================================================
# getopts es el builtin de bash para parsear flags tipo:
#   ./script.sh -u anghelo -p 8080 -v

# -----------------------------------------------------------------------------
# ARGUMENTOS POSICIONALES vs FLAGS
# -----------------------------------------------------------------------------
# Posicional: ./script.sh archivo.txt 80
# Con flags:  ./script.sh -f archivo.txt -p 80 -v

# Los flags son más robustos — el orden no importa y son autodescriptivos.

# -----------------------------------------------------------------------------
# GETOPTS — sintaxis
# -----------------------------------------------------------------------------
# getopts "opciones" variable
# Cada letra es un flag.
# Si la letra tiene : después, espera un argumento.
# Si la cadena empieza con :, maneja errores manualmente (recomendado).

mostrar_ayuda() {
    cat << EOF
Uso: $0 [opciones]

Opciones:
  -u <usuario>   Nombre de usuario
  -p <puerto>    Puerto (default: 8080)
  -v             Modo verbose
  -h             Mostrar esta ayuda

Ejemplos:
  $0 -u anghelo -p 443 -v
  $0 -u root -h
EOF
}

# Valores por defecto
USUARIO=""
PUERTO=8080
VERBOSE=false

# Parsear flags
while getopts ":u:p:vh" opt; do
    case "$opt" in
        u)  USUARIO="$OPTARG" ;;
        p)  PUERTO="$OPTARG" ;;
        v)  VERBOSE=true ;;
        h)  mostrar_ayuda; exit 0 ;;
        :)  echo "Error: -$OPTARG requiere un argumento"; exit 1 ;;
        \?) echo "Error: opción desconocida -$OPTARG"; exit 1 ;;
    esac
done

# Desplazar los argumentos procesados
shift $(( OPTIND - 1 ))

# -----------------------------------------------------------------------------
# VALIDAR ARGUMENTOS REQUERIDOS
# -----------------------------------------------------------------------------
if [[ -z "$USUARIO" ]]; then
    echo "Error: -u <usuario> es requerido"
    mostrar_ayuda
    exit 1
fi

# -----------------------------------------------------------------------------
# USAR LOS FLAGS
# -----------------------------------------------------------------------------
echo "=== Configuración ==="
printf "  %-12s %s\n" "Usuario:"  "$USUARIO"
printf "  %-12s %s\n" "Puerto:"   "$PUERTO"
printf "  %-12s %s\n" "Verbose:"  "$VERBOSE"

if [[ -n "$1" ]]; then
    echo ""
    echo "Argumentos extra (después de los flags): $*"
fi

if [[ "$VERBOSE" == true ]]; then
    echo ""
    echo "[verbose] OPTIND final: $OPTIND"
    echo "[verbose] Argumentos restantes: $#"
fi

# -----------------------------------------------------------------------------
# NOTA SOBRE LONG FLAGS (--opcion)
# -----------------------------------------------------------------------------
# getopts NO soporta flags largos (--usuario, --puerto).
# Para eso se usa getopt (externo) o un while manual:

# while [[ "$#" -gt 0 ]]; do
#     case "$1" in
#         --usuario) USUARIO="$2"; shift 2 ;;
#         --puerto)  PUERTO="$2";  shift 2 ;;
#         --verbose) VERBOSE=true; shift ;;
#         *) echo "Opción desconocida: $1"; exit 1 ;;
#     esac
# done
