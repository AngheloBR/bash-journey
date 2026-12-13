#!/usr/bin/env bash
# Compara los dos canales y el estado sin ejecutar respuestas como texto.
set -u
cd -- "$(dirname -- "$0")/.." || exit 2
nombres=(vacio 01-etiqueta 02-nombre 03-lectura 04-validar 05-lista 06-contar 07-filtrar 08-parte 09-separar 10-apodo 11-revisar 12-pizarra 13-archivo 14-detective 15-opciones 16-panel 17-seleccion 18-fecha 19-borrador 20-paquete 21-huella 22-recuperar 23-horario 24-respaldo 25-disco 26-memoria 27-servicio 28-criterio 29-espera 30-ficha 31-lectura 32-turno)
if (( $# == 0 )); then
    echo '¿Empezamos? Prueba bash lab/empezar.sh o comprueba tu etiqueta con bash lab/probar.sh 1'
    exit 0
fi
if [[ $# != 1 ]]; then echo 'Usa un número del 1 al 32, --ruta1, --ruta2, --ruta3, --ruta4, --todos o --referencia.'; exit 2; fi
carpeta=mis-retos
case $1 in
    --referencia) carpeta=soluciones; retos=({1..32}) ;;
    --todos) retos=({1..32}) ;;
    --ruta1) retos=({1..8}) ;;
    --ruta2) retos=({9..16}) ;;
    --ruta3) retos=({17..24}) ;;
    --ruta4) retos=({25..32}) ;;
    [1-9]|1[0-9]|2[0-9]|3[0-2]) retos=("$1") ;;
    0[1-9]) retos=("${1#0}") ;;
    *) echo 'Reto desconocido. Elige del 1 al 32.'; exit 2 ;;
esac
for orden in timeout cmp diff mktemp; do
    command -v "$orden" >/dev/null || { echo "Falta $orden"; exit 2; }
done
if (( ${retos[-1]} >= 17 && ${retos[0]} <= 24 )); then
    for orden in tar sha256sum date; do
        command -v "$orden" >/dev/null || { echo "Falta $orden"; exit 2; }
    done
fi
tmp=$(mktemp -d) || exit 2
trap 'rm -rf -- "$tmp"' EXIT
total=0
bien=0
faltan=0
pista() {
    case $n in
        17) echo 'Usa nullglob y comprueba el tipo de archivo. La estrella debe quedar fuera de las comillas.'; return ;;
        18) echo 'Verifica la forma y el calendario. No todos los años tienen un 29 de febrero.'; return ;;
        19) echo 'Registra el trap al crear el temporal y conserva el archivo testigo. Un salto de línea ocupa un byte.'; return ;;
        20) echo 'Comprueba ambas notas y el orden del tar. Publica solo si el destino está libre.'; return ;;
        21) echo 'Compara los 64 caracteres del primer campo, sin el nombre del archivo.'; return ;;
        22) echo 'Extrae solo turno.txt. Revisa que ni la nota actual ni un destino anterior cambien.'; return ;;
        23) echo 'Primero el minuto y después la hora. Conserva $HOME como texto y convierte 08 y 09 en decimal.'; return ;;
        24)
            case $1 in
                'Extracción fallida') echo 'Activa pipefail. Una extracción fallida puede parecer una nota vacía.' ;;
                'Copia anterior') echo 'No sustituyas el paquete que ya existe. Devuelve cero e informa de que se omitió.' ;;
                *) echo 'Revisa la fecha, los dos miembros y la limpieza. El destino solo debe contener la copia final.' ;;
            esac
            return ;;
        25) echo 'Cuenta las filas antes de buscar el símbolo de porcentaje.'; return ;;
        26) echo 'Multiplica por 100 antes de dividir. Revisa la unidad.'; return ;;
        27) echo 'Comprueba la línea completa. inactive también contiene active.'; return ;;
        28) echo 'Revisa primero las alertas conocidas y después las dudas.'; return ;;
        29) echo 'Acepta solo enteros canónicos entre 0 y 255.'; return ;;
        30) echo 'Exige tres claves diferentes y conserva los espacios al leer.'; return ;;
        31) echo 'Comprueba los nombres de los lectores de tu carpeta.'; return ;;
        32) echo 'Conserva el código de la decisión antes de imprimir.'; return ;;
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
# Cada mesa contiene solo datos del curso.
preparar_mesa() (
    set -e
    cd "$1"
    mkdir 'mi aula' destino mesa
    printf 'conservar\n' > mesa/testigo
    printf 'sol\n' > 'mi aula/turno.txt'
    printf 'Luna Azul\n\n' > 'mi aula/equipos.txt'
    case $2 in
        'Nota vacía'|'Extracción fallida') : > 'mi aula/turno.txt' ;;
        'Nota ausente') rm 'mi aula/equipos.txt' ;;
        'Nota enlazada') ln -sf turno.txt 'mi aula/equipos.txt' ;;
    esac
    if ((n == 17 || n == 21)); then
        touch 'mi aula/.oculta.txt' 'mi aula/turno tarde.txt' 'mi aula/foto.jpg'
        mkdir 'mi aula/archivo.txt'
        ln -s turno.txt 'mi aula/enlace.txt'
    fi
    if ((n == 22)); then
        cp 'mi aula/turno.txt' esperado
        case $2 in
            'Sin paquete') : ;;
            'Sin miembro') tar -cf 'mi aula/turno.tar' -C 'mi aula' equipos.txt ;;
            'Paquete roto') printf 'roto' > 'mi aula/turno.tar' ;;
            *) tar -cf 'mi aula/turno.tar' -C 'mi aula' turno.txt equipos.txt ;;
        esac
        printf 'hoy\n' > 'mi aula/turno.txt'
    fi
    if [[ $2 == 'Copia anterior' ]]; then
        case $n in
            20) printf 'ayer' > 'mi aula/turno.tar' ;;
            22) printf 'ayer' > 'mi aula/recuperado.txt' ;;
            24) printf 'ayer' > destino/turno-20280301.tar ;;
        esac
    fi
    if [[ $2 == 'Extracción fallida' ]]; then
        mkdir simulacion
        printf '%s\n' '#!/usr/bin/env bash' 'if [[ $1 == -cf || $3 == equipos.txt ]]; then exec /usr/bin/tar "$@"; fi' 'exit 1' > simulacion/tar
        chmod 700 simulacion/tar
    fi
    cp -a 'mi aula' inicial
)
revisar_mesa() (
    set -o pipefail
    cd "$1" || exit 1
    archivo='mi aula/turno.tar'
    if (( n == 24 )); then
        archivo=destino/turno-20280301.tar
        if [[ $2 == 'Reloj local' ]]; then archivo="destino/turno-$(date +%Y%m%d).tar"; fi
    elif (( n == 22 )); then archivo='mi aula/recuperado.txt'
    fi
    if (( n == 19 )); then
        [[ $(ls -A mesa) == testigo ]] && cmp -s mesa/testigo <(printf 'conservar\n')
        exit $?
    fi
    if (( n != 20 && n != 22 && n != 24 )); then return 0; fi
    for f in turno.txt equipos.txt; do
        if [[ -f inicial/$f ]]; then cmp -s "inicial/$f" "mi aula/$f" || return 1; fi
    done
    if [[ $2 == 'Copia anterior' ]]; then
        cmp -s "$archivo" <(printf 'ayer') || return 1
    elif (( $3 != 0 )); then
        [[ ! -e $archivo && ! -L $archivo ]] || return 1
    elif (( n == 22 )); then
        [[ -f $archivo && ! -L $archivo ]] && cmp -s esperado "$archivo" || return 1
    else
        [[ -f $archivo && ! -L $archivo ]] || return 1
        [[ $(tar -tf "$archivo") == $'turno.txt\nequipos.txt' ]] || return 1
        for f in turno.txt equipos.txt; do
            tar -xOf "$archivo" "$f" | cmp -s - "inicial/$f" || return 1
        done
    fi
    if ((n == 24)); then
        if (( $3 == 0 )); then [[ $(ls -A destino) == "${archivo##*/}" ]] || return 1
        else [[ -z $(ls -A destino) ]] || return 1; fi
    fi
    return 0
)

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
    if (( n >= 17 && n <= 24 )); then
        preparar_mesa "$tmp/$total" "$titulo"
        if (( $? != 0 )); then echo 'No pude preparar la práctica temporal.'; exit 2; fi
    fi
    (cd "$tmp/$total" || exit 2
     if (( n >= 17 && n <= 24 )); then export TMPDIR="$PWD/mesa"; fi
     if [[ $titulo == 'Temporal inaccesible' ]]; then export TMPDIR="$PWD/ausente"; fi
     if [[ $titulo == 'Extracción fallida' ]]; then export PATH="$PWD/simulacion:$PATH"; fi
     ulimit -f 1024
     timeout -k 1s 3s bash "$script" "$@") < "$tmp/entrada" > "$tmp/uno" 2> "$tmp/dos"
    real=$?
    local archivos=0
    if (( n >= 17 && n <= 24 )); then revisar_mesa "$tmp/$total" "$titulo" "$estado" 2>/dev/null || archivos=1; fi
    if [[ $archivos == 0 && $real == "$estado" ]] && cmp -s "$tmp/normal" "$tmp/uno" && cmp -s "$tmp/mensaje" "$tmp/dos"; then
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
    17)
        caso 'Nombres con espacio' '' $'equipos.txt\nturno tarde.txt\nturno.txt\n' '' 0 'mi aula'
        caso 'Carpeta vacía' '' '' '' 0 destino
        caso 'Carpeta ausente' '' '' $'Revisa la carpeta\n' 2 nada
        caso 'Falta la carpeta' '' '' $'Revisa la carpeta\n' 2
        caso 'Carpeta sobrante' '' '' $'Revisa la carpeta\n' 2 destino otra ;;
    18)
        caso 'Fecha bisiesta' '' $'turno-20280229.tar\n' '' 0 2028-02-29
        caso 'Límite inferior' '' $'turno-20000101.tar\n' '' 0 2000-01-01
        caso 'Límite superior' '' $'turno-20991231.tar\n' '' 0 2099-12-31
        for fecha in 2027-02-29 2027-04-31 2026-1-02 20270101 tomorrow 1999-01-01 2100-01-01; do
            caso "Fecha imposible o inválida · $fecha" '' '' $'Fecha inválida\n' 2 "$fecha"
        done
        caso 'Sin fecha' '' '' $'Fecha inválida\n' 2 ;;
    19)
        caso 'Texto sin salto' 'sol' $'Borrador listo\n' '' 0
        caso 'Solo un salto' $'\n' $'Borrador listo\n' '' 0
        caso 'Sin bytes' '' '' $'Sin notas\n' 3
        caso 'Temporal inaccesible' 'texto' '' $'No pude guardar\n' 1 ;;
    20)
        caso 'Mochila completa' '' $'Copia creada\n' '' 0 'mi aula'
        caso 'Nota vacía' '' $'Copia creada\n' '' 0 'mi aula'
        caso 'Copia anterior' '' '' $'Copia no creada\n' 1 'mi aula'
        caso 'Nota ausente' '' '' $'Revisa las notas\n' 2 'mi aula'
        caso 'Nota enlazada' '' '' $'Revisa las notas\n' 2 'mi aula'
        caso 'Sin argumento' '' '' $'Revisa las notas\n' 2 ;;
    21)
        suma=$(printf 'sol\n' | sha256sum)
        suma=${suma%% *}
        caso 'Huella correcta' '' $'Copia intacta\n' '' 0 'mi aula/turno.txt' "$suma"
        caso 'Contenido diferente' '' '' $'Copia cambiada\n' 3 'mi aula/equipos.txt' "$suma"
        caso 'Huella corta' '' '' $'Revisa archivo y huella\n' 2 'mi aula/turno.txt' abc
        caso 'Enlace en vez de archivo' '' '' $'Revisa archivo y huella\n' 2 'mi aula/enlace.txt' "$suma"
        caso 'Archivo ausente' '' '' $'Revisa archivo y huella\n' 2 nada "$suma"
        caso 'Falta la referencia' '' '' $'Revisa archivo y huella\n' 2 ejemplo.txt ;;
    22)
        caso 'Recuperar la de ayer' '' $'Nota recuperada\n' '' 0 'mi aula'
        caso 'Nota vacía' '' $'Nota recuperada\n' '' 0 'mi aula'
        caso 'Copia anterior' '' '' $'No pude recuperar\n' 1 'mi aula'
        caso 'Paquete roto' '' '' $'No pude recuperar\n' 1 'mi aula'
        caso 'Sin miembro' '' '' $'No pude recuperar\n' 1 'mi aula'
        caso 'Sin paquete' '' '' $'Revisa el paquete\n' 2 'mi aula' ;;
    23)
        caso 'Madrugada' '' $'5 8 * * * /usr/bin/bash "$HOME/journey-diario.sh"\n' '' 0 08:05
        caso 'Minuto nueve' '' $'9 9 * * * /usr/bin/bash "$HOME/journey-diario.sh"\n' '' 0 09:09
        caso 'Medianoche' '' $'0 0 * * * /usr/bin/bash "$HOME/journey-diario.sh"\n' '' 0 00:00
        caso 'Último minuto' '' $'59 23 * * * /usr/bin/bash "$HOME/journey-diario.sh"\n' '' 0 23:59
        for hora in 24:00 23:60 8:30 09:3 ab:cd; do
            caso "Hora inválida · $hora" '' '' $'Usa HH:MM\n' 2 "$hora"
        done
        caso 'Dos horas' '' '' $'Usa HH:MM\n' 2 08:05 10:00 ;;
    24)
        caso 'Respaldo completo' '' $'Verificada: turno-20280301.tar\n' '' 0 'mi aula' destino 2028-03-01
        caso 'Nota vacía' '' $'Verificada: turno-20280301.tar\n' '' 0 'mi aula' destino 2028-03-01
        caso 'Copia anterior' '' $'Ya existe: turno-20280301.tar\n' '' 0 'mi aula' destino 2028-03-01
        caso 'Extracción fallida' '' '' $'Respaldo fallido\n' 1 'mi aula' destino 2028-03-01
        caso 'Nota ausente' '' '' $'Revisa origen, destino y fecha\n' 2 'mi aula' destino 2028-03-01
        caso 'Nota enlazada' '' '' $'Revisa origen, destino y fecha\n' 2 'mi aula' destino 2028-03-01
        caso 'Sin destino' '' '' $'Revisa origen, destino y fecha\n' 2 'mi aula'
        caso 'Destino inexistente' '' '' $'Revisa origen, destino y fecha\n' 2 'mi aula' nada 2028-03-01
        caso 'Fecha inventada' '' '' $'Revisa origen, destino y fecha\n' 2 'mi aula' destino 2027-02-29
        caso 'Reloj local' '' "Verificada: turno-$(date +%Y%m%d).tar"$'\n' '' 0 'mi aula' destino ;;
    25)
        caso 'Dos líneas' $'Use%\n  82%\n' $'82\n' '' 0
        caso 'Base diez' $'Use%\n\t008% ' $'8\n' '' 0
        caso 'Lleno' $'Use%\n100%\n' $'100\n' '' 0
        for dato in '' $'Use%\n101%' $'Use%\n-1%' $'Use%\n50%\n90%' $'Uso\n40%' $'Use%\n10'; do
            caso 'Medida desconocida' "$dato" $'?\n' '' 0
        done ;;
    26)
        caso 'Cuenta la disponible' $'MemFree: 80 kB\nMemAvailable: 2000 kB\nMemTotal: 8000 kB' $'25\n' '' 0
        caso 'Sin redondeo' $'MemTotal: 3 kB\nMemAvailable: 2 kB\n' $'66\n' '' 0
        caso 'Cero disponible' $'MemTotal: 08 kB\nMemAvailable: 0 kB' $'0\n' '' 0
        for dato in '' 'MemAvailable: 9 kB' 'MemAvailable: 1 MB' 'MemAvailable: -1 kB' $'MemAvailable: 1 kB\nMemAvailable: 2 kB'; do
            caso 'Memoria dudosa' $'MemTotal: 8 kB\n'"$dato" $'?\n' '' 0
        done
        caso 'Sin divisor' $'MemTotal: 0 kB\nMemAvailable: 0 kB' $'?\n' '' 0 ;;
    27)
        caso 'En marcha' active $'ACTIVO\n' '' 0
        caso 'Parado' inactive $'PARADO\n' '' 0
        caso 'Fallido' failed $'FALLO\n' '' 0
        for cambio in activating deactivating reloading; do caso 'Transición' "$cambio" $'CAMBIO\n' '' 0; done
        for dato in '' unknown $'active\nfailed\n'; do caso 'Sin respuesta clara' "$dato" $'?\n' '' 0; done ;;
    28)
        caso 'Margen' '' $'OK\n' '' 0 79 21 ACTIVO
        caso 'Disco al límite' '' $'AVISO\n' '' 1 80 21 ACTIVO
        caso 'Memoria al límite' '' $'AVISO\n' '' 1 0 20 ACTIVO
        caso 'Aviso y duda' '' $'PENDIENTE\n' '' 3 89 '?' ACTIVO
        caso 'Reiniciando' '' $'PENDIENTE\n' '' 3 0 100 CAMBIO
        caso 'Falta servicio' '' $'PENDIENTE\n' '' 3 0 100 '?'
        caso 'Disco y duda' '' $'ALERTA\n' '' 2 90 '?' ACTIVO
        caso 'Poca memoria' '' $'ALERTA\n' '' 2 '?' 10 CAMBIO
        for dato in PARADO FALLO; do caso 'Servicio detenido' '' $'ALERTA\n' '' 2 10 90 "$dato"; done
        for dato in 08 '1+2' 101 -1; do caso 'Número incorrecto' '' '' $'Formato inválido\n' 64 "$dato" 0 FALLO; done
        caso 'Mal servicio' '' '' $'Formato inválido\n' 64 100 0 otro
        caso 'Falta argumento' '' '' $'Formato inválido\n' 64 0 0 ;;
    29)
        caso 'Puntual' '' $'A TIEMPO\n' '' 0 0
        caso 'Límite' '' $'TIEMPO AGOTADO\n' '' 0 124
        for dato in 125 126 127; do caso 'Indisponible' '' $'NO DISPONIBLE\n' '' 0 "$dato"; done
        for dato in 1 137 255; do caso 'Otros fallos' '' $'FALLO\n' '' 0 "$dato"; done
        for dato in 256 08 -1 x; do caso 'Código inválido' '' '' $'Formato inválido\n' 64 "$dato"; done
        caso 'Dos argumentos' '' '' $'Formato inválido\n' 64 1 2 ;;
    30)
        caso 'Desorden' $'servicio=ACTIVO\nmemoria=50\ndisco=82' $'82 50 ACTIVO\n' '' 0
        caso 'Incógnitas' $'disco=?\nservicio=CAMBIO\nmemoria=?\n' $'? ? CAMBIO\n' '' 0
        for dato in '' ' disco=1' 'disco=3=4' 'otro=3' 'disco=08' 'disco=101' $'disco=2\ndisco=2' $'disco=2\n\n'; do
            caso 'Ficha incorrecta' $'servicio=ACTIVO\nmemoria=50\n'"$dato" '' $'Formato inválido\n' 64
        done ;;
    31)
        caso 'Lectura de aula' '' $'disco=82\nmemoria=50\nservicio=ACTIVO\n' '' 0 --demo
        caso 'Falta modo' '' '' $'Formato inválido\n' 64
        caso 'Modo desconocido' '' '' $'Formato inválido\n' 64 --otro
        caso 'Modo doble' '' '' $'Formato inválido\n' 64 --local --demo ;;
    32)
        caso 'Normal' $'disco=20\nmemoria=80\nservicio=ACTIVO' $'OK\nDisco usado 20% | RAM disponible 80% | Servicio ACTIVO\nGuarda esta lectura como referencia.\n' '' 0 --ficha
        caso 'Aviso' $'disco=82\nmemoria=50\nservicio=ACTIVO\n' $'AVISO\nDisco usado 82% | RAM disponible 50% | Servicio ACTIVO\nCompara con la lectura anterior.\n' '' 1 --ficha
        caso 'Grave' $'memoria=9\ndisco=?\nservicio=?' $'ALERTA\nDisco usado ? | RAM disponible 9% | Servicio ?\nRevisa primero la señal crítica.\n' '' 2 --ficha
        caso 'Incompleto' $'disco=10\nmemoria=?\nservicio=CAMBIO' $'PENDIENTE\nDisco usado 10% | RAM disponible ? | Servicio CAMBIO\nRepite la consulta incompleta.\n' '' 3 --ficha
        caso 'Faltan notas' 'disco=80' '' $'Formato inválido\n' 64 --ficha
        caso 'Sin opción' '' '' $'Formato inválido\n' 64
        caso 'Dos opciones' '' '' $'Formato inválido\n' 64 --ficha --local ;;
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
    --todos|--ruta4|32) echo '¡Guardia completada! Prueba ahora tu propia ficha en ENTREGA-4.md.' ;;
    --ruta3|24) echo '¡Cápsula verificada! Te espera el ensayo del horario en ENTREGA-3.md.' ;;
    --ruta2|16) echo '¡Panel listo! Prueba tu caso personal en ENTREGA-2.md.' ;;
    --ruta1|8) echo '¡Tu parte del turno está listo! En ENTREGA.md puedes anotar tu propio ejemplo. Continúa en clases/09.md.' ;;
    *) printf '¡Reto %d superado! Puedes dejarlo aquí y volver con clases/%02d.md.\n' "$n" "$((n+1))" ;;
esac
