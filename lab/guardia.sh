#!/usr/bin/env bash
cd -- "$(dirname -- "$0")/.." || exit 1
echo 'Luna Azul · Tu primera guardia'
echo 'El disco muestra uso y la RAM muestra disponibilidad.'
echo 'a) OK    b) AVISO    c) ALERTA    d) PENDIENTE'
echo 'p) Pista    q) Pausa    Puedes volver a intentar cada caso.'
ronda() {
    local estado tecla opcion
    estado=$(bash soluciones/28-criterio.sh "$2" "$3" "$4")
    case $estado in
        OK) tecla=a ;; AVISO) tecla=b ;; ALERTA) tecla=c ;; PENDIENTE) tecla=d ;;
        *) echo 'Revisa que esté la solución 28.'; exit 1 ;;
    esac
    printf '\n%s · Disco %s de 100 · RAM %s de 100 · Servicio %s\n' "$1" "$2" "$3" "$4"
    while true; do
        printf '¿Qué anotas? [a/b/c/d/p/q] '
        if ! IFS= read -r opcion; then printf '\nEn pausa.\n'; exit 0; fi
        case ${opcion,,} in
            q) echo 'En pausa. Vuelve a jugar cuando quieras.'; exit 0 ;;
            p) printf 'Pista · %s\n' "$5" ;;
            "$tecla") printf '¡Eso es! %s · %s\n' "$estado" "$6"; break ;;
            a|b|c|d) printf 'Otra oportunidad. %s\n' "$5" ;;
            *) echo 'Prueba con una letra. La p te da una pista.' ;;
        esac
    done
}
ronda '1/4' 79 21 ACTIVO 'El aviso empieza en 80 de disco o 20 de RAM disponible.' 'Ambos valores están a un punto del aviso.'
ronda '2/4' 80 21 ACTIVO '¿Qué cambió respecto al primer caso?' 'El umbral incluye el 80.'
ronda '3/4' 80 '?' ACTIVO 'Una duda tiene prioridad sobre un aviso.' 'Hace falta repetir la medición de memoria.'
ronda '4/4' 90 '?' ACTIVO 'Una alerta conocida tiene prioridad sobre una duda.' 'El disco ya llegó a 90 aunque falte la memoria.'
echo '¡Guardia completada! En ENTREGA-4.md puedes inventar un caso para Ana.'
