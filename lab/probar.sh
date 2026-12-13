#!/usr/bin/env bash
# Compara los dos canales y el estado sin ejecutar respuestas como texto.
set -u
cd -- "$(dirname -- "$0")/.." || exit 2
nombres=(vacio 01-etiqueta 02-nombre 03-lectura 04-validar 05-lista 06-contar 07-filtrar 08-parte 09-separar 10-apodo 11-revisar 12-pizarra 13-archivo 14-detective 15-opciones 16-panel)
if (( $# == 0 )); then
    echo '¿Empezamos? Prueba bash lab/empezar.sh o comprueba tu etiqueta con bash lab/probar.sh 1'
    exit 0
fi
if [[ $# != 1 ]]; then echo 'Usa un número del 1 al 16, --ruta1, --ruta2, --todos o --referencia.'; exit 2; fi
carpeta=mis-retos
case $1 in
    --referencia) carpeta=soluciones; retos=({1..16}) ;;
    --todos) retos=({1..16}) ;;
    --ruta1) retos=({1..8}) ;;
    --ruta2) retos=({9..16}) ;;
    [1-9]|1[0-6]) retos=("$1") ;;
    0[1-9]) retos=("${1#0}") ;;
    *) echo 'Reto desconocido. Elige del 1 al 16.'; exit 2 ;;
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
    case $n in
        9) echo 'Busca el primer separador. Para el texto de la derecha usa el recorte más corto desde el inicio.'; return ;;
        10) echo 'Guarda la salida de la función en otra variable. Conserva el nombre original con sus espacios.'; return ;;
        11) echo 'Comprueba los extremos ^ y $ de la regla y usa =~ con la variable del patrón sin comillas.'; return ;;
        12) echo 'Apunta cada nombre una sola vez, pero reemplaza su estado en cada aviso válido.'; return ;;
        13) echo 'Comprueba si la ruta es un archivo normal legible. Rodéala de comillas para conservar los espacios.'; return ;;
        14) echo 'Cuenta por separado fichas válidas y fallos. Recuerda el último mensaje sin salto.'; return ;;
        15) echo 'Revisa OPTARG y las palabras que quedan tras shift. Muestra la ayuda solo cuando todo sea válido.'; return ;;
        16)
            case $1 in
                *ayuda*|Ayuda*|Falta*|Estado*|Sobra*) echo 'Resuelve primero las opciones, antes de empezar a leer el registro.' ;;
                Sin*|Ningún*) echo 'Si ninguna ficha pasa la regla, escribe el aviso por el canal 2 y termina con código 3.' ;;
                *) echo 'Aplica el filtro al final. Las cabeceras cuentan todo el registro, incluso si no muestras ninguna máquina.' ;;
            esac
            return ;;
    esac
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
    # Los datos de prueba pertenecen solo a este caso.
    mkdir "$tmp/$total" || exit 2
    touch "$tmp/$total/ejemplo.txt"
    if (( n == 13 )); then printf 'uno\ndos' > "$tmp/$total/turno tarde.txt"; fi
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
    9)
        caso 'Primer aviso' '' $'luna → OK\n' '' 0 luna:OK
        caso 'Dos separadores' '' $'Luna Azul → uno:dos\n' '' 0 'Luna Azul:uno:dos'
        caso 'Sin texto a la derecha' '' $'sol → \n' '' 0 sol:
        caso 'Sin separador' '' '' $'Usa nombre:estado\n' 2 sol
        caso 'Sin aviso' '' '' $'Usa nombre:estado\n' 2
        caso 'Dos avisos' '' '' $'Usa nombre:estado\n' 2 a:b c:d ;;
    10)
        caso 'Un apodo' '' $'LUNA = luna\n' '' 0 LUNA
        caso 'Apodos con espacios' '' $'SoL = sol\nAula  Dos = aula  dos\n' '' 0 SoL 'Aula  Dos'
        caso 'Guion y porcentaje' '' $'ABC-10% = abc-10%\n' '' 0 ABC-10%
        caso 'Ningún apodo' '' '' '' 0 ;;
    11)
        caso 'Ficha mínima' '' $'a tiene estado OK\n' '' 0 a:OK
        caso 'Guion y número' '' $'web-2 tiene estado FALLO\n' '' 0 web-2:FALLO
        for invalida in ':OK' '1a:OK' 'Luna:OK' 'a:OK extra' 'a:ok' 'sol_2:OK'; do
            caso "Rechazar <$invalida>" '' '' $'Ficha inválida\n' 2 "$invalida"
        done
        caso 'Falta la ficha' '' '' $'Ficha inválida\n' 2
        caso 'Sobra una palabra' '' '' $'Ficha inválida\n' 2 a:OK otra ;;
    12)
        caso 'Pizarra vacía' '' '' '' 0
        caso 'Última línea sin salto' $'luna:FALLO\nluna:OK' $'luna:OK\n' '' 0
        caso 'Primera aparición' $'z:OK\na:OK\nz:FALLO\n' $'z:FALLO\na:OK\n' '' 0
        caso 'Ficha inválida al final' $'a:OK\na:ROTO\n:OK\n' $'a:OK\n' '' 0
        caso 'Mensajes de práctica' "$(<datos/avisos.txt)" $'luna:OK\nsol:FALLO\nnube-2:OK\n' '' 0 ;;
    13)
        caso 'Texto por entrada' $'sol\n\nuna  luz' $'> sol\n> \n> una  luz\n' '' 0
        caso 'Ruta con espacio' 'ignorar' $'> uno\n> dos\n' '' 0 'turno tarde.txt'
        caso 'Archivo vacío' 'ignorar' '' '' 0 ejemplo.txt
        caso 'Ruta inexistente' '' '' $'Revisa la ruta\n' 2 ausente
        caso 'Una carpeta' '' '' $'Revisa la ruta\n' 2 .
        caso 'Dos rutas' '' '' $'Revisa la ruta\n' 2 ejemplo.txt ejemplo.txt ;;
    14)
        caso 'Sin avisos' '' '' $'Sin datos válidos\n' 3
        caso 'Solo ruido' $'OOPS\n:OK\n' '' $'Sin datos válidos\n' 3
        caso 'Todo en orden' $'a:OK\nb:OK\n' $'Fallos observados: 0\n' '' 0
        caso 'Dos caídas del mismo equipo' $'a:FALLO\na:OK\na:FALLO' $'Fallos observados: 2\n' '' 0
        caso 'Tres caídas en el registro' "$(<datos/avisos.txt)" $'Fallos observados: 3\n' '' 0 ;;
    15)
        caso 'Modo inicial' '' $'Modo: TODOS\n' '' 0
        caso 'Filtrar OK' '' $'Modo: OK\n' '' 0 -e OK
        caso 'Filtrar FALLO' '' $'Modo: FALLO\n' '' 0 -e FALLO
        caso 'Mostrar ayuda' '' $'Uso: filtro [-e OK|FALLO]\n' '' 0 -h
        caso 'Sin valor' '' '' $'Revisa las opciones\n' 2 -e
        caso 'Valor desconocido' '' '' $'Revisa las opciones\n' 2 -e ERROR
        caso 'Opción repetida' '' '' $'Revisa las opciones\n' 2 -e OK -e OK
        caso 'Ayuda y filtro' '' '' $'Revisa las opciones\n' 2 -h -e OK
        caso 'Palabra suelta' '' '' $'Revisa las opciones\n' 2 galleta
        caso 'Opción sorpresa' '' '' $'Revisa las opciones\n' 2 -z ;;
    16)
        registro=$(<datos/avisos.txt)
        caso 'Foto completa' "$registro" $'Equipos: 3\nDescartadas: 1\nluna:OK\nsol:FALLO\nnube-2:OK\n' '' 0
        caso 'Solo fallos vigentes' "$registro" $'Equipos: 3\nDescartadas: 1\nsol:FALLO\n' '' 0 -e FALLO
        caso 'Solo recuperados' "$registro" $'Equipos: 3\nDescartadas: 1\nluna:OK\nnube-2:OK\n' '' 0 -e OK
        caso 'Ya se recuperó' $'a:FALLO\na:OK' $'Equipos: 1\nDescartadas: 0\n' '' 0 -e FALLO
        caso 'Descartes y orden' $'\nz:OK\na:OK\nz:FALLO\nz:otro\nLUNA:OK\n' $'Equipos: 2\nDescartadas: 3\nz:FALLO\na:OK\n' '' 0
        caso 'Sin registros' '' '' $'Sin datos válidos\n' 3
        caso 'Ningún dato válido' $'1:OK\nA:FALLO' '' $'Sin datos válidos\n' 3
        caso 'Pedir ayuda' '' $'Uso: panel [-e OK|FALLO] < registro\n' '' 0 -h
        caso 'Ayuda repetida' '' '' $'Revisa las opciones\n' 2 -h -h
        caso 'Falta un estado' '' '' $'Revisa las opciones\n' 2 -e
        caso 'Estado inventado' "$registro" '' $'Revisa las opciones\n' 2 -e OTRO
        caso 'Sobra una palabra' "$registro" '' $'Revisa las opciones\n' 2 texto ;;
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
    --todos|--ruta2|16) echo '¡Panel listo! Prueba tu caso personal en ENTREGA-2.md.' ;;
    --ruta1|8) echo '¡Tu parte del turno está listo! En ENTREGA.md puedes anotar tu propio ejemplo. Continúa en clases/09.md.' ;;
    *) printf '¡Reto %d superado! Puedes dejarlo aquí y volver con clases/%02d.md.\n' "$n" "$((n+1))" ;;
esac
