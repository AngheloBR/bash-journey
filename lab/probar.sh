#!/usr/bin/env bash
# Compara los dos canales y el estado sin ejecutar respuestas como texto.
set -u
cd -- "$(dirname -- "$0")/.." || exit 2
nombres=(vacio 01-etiqueta 02-nombre 03-lectura 04-validar 05-lista 06-contar 07-filtrar 08-parte)
if (( $# == 0 )); then
    echo '¿Empezamos? Prueba bash lab/empezar.sh o comprueba tu etiqueta con bash lab/probar.sh 1'
    exit 0
fi
if [[ $# != 1 ]]; then echo 'Usa un número del 1 al 8, --todos o --referencia.'; exit 2; fi
carpeta=mis-retos
case $1 in
    --referencia) carpeta=soluciones; retos=(1 2 3 4 5 6 7 8) ;;
    --todos) retos=(1 2 3 4 5 6 7 8) ;;
    [1-8]) retos=("$1") ;;
    *) echo 'Reto desconocido. Elige del 1 al 8.'; exit 2 ;;
esac
for orden in timeout cmp diff mktemp; do
    command -v "$orden" >/dev/null || { echo "Falta $orden"; exit 2; }
done
tmp=$(mktemp -d) || exit 2
trap 'rm -rf -- "$tmp"' EXIT
total=0
bien=0
faltan=0
pista() {
    case "$1" in
        Etiqueta*) echo 'Revisa las dos líneas. ¿Falta Estado: listo o el salto final?' ;;
        Porcentaje*) echo 'El texto del nombre va después de la plantilla, en el lugar de %s.' ;;
        Asterisco*) echo 'Un asterisco sin comillas puede convertirse en nombres de archivos. Prueba "$nombre".' ;;
        Dos\ espacios*|Una\ palabra*|Sin\ argumento) echo 'Mira si "$nombre" llega entero, incluso cuando está vacío.' ;;
        Espacios*|Barra*|Solo\ la*|Línea\ vacía)
            if (( n == 3 )); then echo 'Prueba una sola lectura con IFS= read -r nombre. Conserva los espacios y las barras.'
            else echo 'Una línea vacía terminada en Enter también se cuenta.'; fi ;;
        *argumentos|Nombre*|Sin\ dato|Un\ espacio) echo 'Revisa la cantidad de argumentos y su longitud. El aviso va por el canal 2.' ;;
        Lista*|Dos\ equipos*|Dato*) echo 'Prueba for nombre in "$@". Así cada dato conserva su lugar.' ;;
        Sin\ último*|Registro*) echo 'Revisa la última línea. Puede tener texto aunque no termine en un salto.' ;;
        Sin\ bytes|Saltos*) echo 'Empieza en cero y suma una vez por línea, incluso si está vacía.' ;;
        Ayuda|Opción*|Argumento*) echo 'Antes de leer los mensajes, decide si pidieron ayuda o enviaron una opción desconocida.' ;;
        Sin\ mensajes) echo 'El informe también debe aparecer cuando todos los contadores valen cero.' ;;
        *) echo 'Fíjate en el inicio de cada línea. ERROR debe ir seguido de un espacio.' ;;
    esac
}
caso() {
    local titulo=$1 entrada=$2 salida=$3 error=$4 estado=$5 real
    shift 5
    ((total+=1))
    printf '%s' "$entrada" > "$tmp/entrada"
    printf '%s' "$salida" > "$tmp/normal"
    printf '%s' "$error" > "$tmp/mensaje"
    # Cada ejecución arranca en una carpeta vacía excepto por un archivo señuelo.
    mkdir "$tmp/$total" || exit 2
    touch "$tmp/$total/ejemplo.txt"
    (cd "$tmp/$total" || exit 2
     ulimit -f 1024
     timeout -k 1s 3s bash "$script" "$@") < "$tmp/entrada" > "$tmp/uno" 2> "$tmp/dos"
    real=$?
    if [[ $real == "$estado" ]] && cmp -s "$tmp/normal" "$tmp/uno" && cmp -s "$tmp/mensaje" "$tmp/dos"; then
        ((bien+=1))
        printf '  ✓ %s\n' "$titulo"
    else
        if (( ! explicado )); then
            explicado=1
            printf '  → Empecemos por «%s».\n' "$titulo"
            if (( real == 124 )); then
                echo 'La prueba esperó tres segundos. Comprueba si tu programa sigue esperando otra línea.'
            else
                pista "$titulo"
            fi
            if (( estado != real )); then printf '  Código esperado %d · Recibido %d\n' "$estado" "$real"; fi
            if ! cmp -s "$tmp/normal" "$tmp/uno"; then
                printf '  Esperábamos ver\n'; head -c 350 "$tmp/normal"; printf '\n  Tu programa mostró\n'
                if [[ -s $tmp/uno ]]; then head -c 350 "$tmp/uno"; else echo '(sin texto)'; fi
                printf '\n'
            fi
            if ! cmp -s "$tmp/mensaje" "$tmp/dos"; then
                echo '  Mira también el canal de errores. ¿Usaste >&2 donde hacía falta?'
                head -c 260 "$tmp/dos"; printf '\n'
            fi
            printf '  Si parecen iguales, revisa los espacios y el salto final. Vuelve a probar con bash lab/probar.sh %d\n' "$n"
        fi
        if [[ ${DETALLE:-0} == 1 ]]; then
            printf '  Detalle · %s\n' "$titulo"
            diff -u --label 'Salida esperada' --label 'Salida recibida' "$tmp/normal" "$tmp/uno" | head -n 18
            diff -u --label 'Error esperado' --label 'Error recibido' "$tmp/mensaje" "$tmp/dos" | head -n 18
        fi
    fi
}
for n in "${retos[@]}"; do
    explicado=0
    script="$PWD/$carpeta/${nombres[n]}.sh"
    printf '\n%s\n' "${nombres[n]}"
    if [[ ! -f $script ]]; then
        if [[ $n == 1 && $carpeta == mis-retos ]]; then echo 'Puedes preparar tu primer archivo con bash lab/empezar.sh'; fi
        printf 'Crea %s/%s.sh y vuelve a intentarlo.\n' "$carpeta" "${nombres[n]}"
        ((faltan+=1)); continue
    fi
    if ! bash -n "$script" 2>"$tmp/sintaxis"; then
        echo 'Bash se detuvo antes de empezar. Revisa si quedó una comilla, un if o un bucle sin cerrar.'
        head -n 3 "$tmp/sintaxis"
        ((faltan+=1)); continue
    fi
    case $n in
    1)
        caso 'Etiqueta completa y salto final' '' $'Servidor: Luna Azul\nEstado: listo\n' '' 0 ;;
    2)
        caso 'Una palabra' '' $'Servidor: <Sol>\n' '' 0 Sol
        caso 'Dos espacios' '' $'Servidor: <Luna  Azul>\n' '' 0 'Luna  Azul'
        caso 'Porcentaje literal' '' $'Servidor: <100%>\n' '' 0 '100%'
        caso 'Asterisco literal' '' $'Servidor: <*>\n' '' 0 '*'
        caso 'Sin argumento' '' $'Servidor: <>\n' '' 0 ;;
    3)
        caso 'Espacios exteriores' $'  Ana  \n' $'Ficha: [  Ana  ]\n' '' 0
        caso 'Barra invertida' $'A\\B\n' $'Ficha: [A\\B]\n' '' 0
        caso 'Solo la primera' $'uno\ndos\n' $'Ficha: [uno]\n' '' 0
        caso 'Línea vacía' $'\n' $'Ficha: []\n' '' 0 ;;
    4)
        caso 'Nombre válido' '' $'OK: Sol Azul\n' '' 0 'Sol Azul'
        caso 'Un espacio' '' $'OK:  \n' '' 0 ' '
        caso 'Sin dato' '' '' $'Falta un nombre válido\n' 2
        caso 'Nombre vacío' '' '' $'Falta un nombre válido\n' 2 ''
        caso 'Demasiados argumentos' '' '' $'Falta un nombre válido\n' 2 uno dos ;;
    5)
        caso 'Lista vacía' '' '' '' 0
        caso 'Dos equipos' '' $'1. Sol\n2. Luna Azul\n' '' 0 Sol 'Luna Azul'
        caso 'Dato vacío y guion' '' $'1. \n2. -n\n' '' 0 '' -n ;;
    6)
        caso 'Sin bytes' '' $'Registros: 0\n' '' 0
        caso 'Línea vacía' $'\n' $'Registros: 1\n' '' 0
        caso 'Sin último salto' $'uno\ndos' $'Registros: 2\n' '' 0
        caso 'Saltos seguidos' $'a\n\nb\n' $'Registros: 3\n' '' 0 ;;
    7)
        caso 'Sin errores' $'INFO ERROR ayer\n' $'Errores: 0\n' '' 0
        caso 'Orden y repetición' $'ERROR b\nWARN a\nERROR b\nERROR a' $'Errores: 3\nERROR b\nERROR b\nERROR a\n' '' 0
        caso 'Prefijo exacto' $'ERRORX uno\n ERROR dos\nERROR  tres\n' $'Errores: 1\nERROR  tres\n' '' 0 ;;
    8)
        caso 'Ayuda' '' $'Uso: parte < registro\n' '' 0 --ayuda
        caso 'Opción desconocida' '' '' $'Opción no válida\n' 2 --otra
        caso 'Argumento sobrante' '' '' $'Opción no válida\n' 2 --ayuda otra
        caso 'Sin mensajes' '' $'Total: 0\nErrores: 0\nAvisos: 0\n' '' 0
        caso 'Registro incluido' "$(<datos/turno.txt)" $'Total: 4\nErrores: 2\nAvisos: 1\n' '' 0
        caso 'Mezcla de prefijos' $'\nERRORX\nINFO ERROR\nWARN hoy\nERROR fin' $'Total: 5\nErrores: 1\nAvisos: 1\n' '' 0 ;;
    esac
done
if ((total == 0)); then echo "No se ejecutaron pruebas. Revisa los archivos pendientes."; exit 1; fi
printf '\n%d/%d pruebas correctas · %d archivos pendientes\n' "$bien" "$total" "$faltan"
if ((bien != total || faltan != 0)); then
    echo 'Corrige una cosa por vez. En tu clase hay dos pistas antes de la solución.'
    exit 1
fi
case $1 in
    --referencia) echo 'Los ejemplos funcionan. Cuando quieras, empieza con bash lab/empezar.sh.' ;;
    --todos|8) echo '¡Tu parte del turno está listo! En ENTREGA.md puedes anotar tu propio ejemplo.' ;;
    *) printf '¡Reto %d superado! Puedes dejarlo aquí y volver con clases/%02d.md.\n' "$n" "$((n+1))" ;;
esac
