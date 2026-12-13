# Cómo comprobar tus scripts

[Inicio](../README.md) · [Preparación](../PREPARAR.md)

Si acabas de llegar, prueba `bash lab/empezar.sh`. Cuando tengas tu propio archivo, elige una de estas órdenes en la carpeta principal.

| Orden | Qué comprueba |
|---|---|
| `bash lab/probar.sh 2` | Tu archivo mis-retos/02-nombre.sh. Cambia el número por otro entre 1 y 32. |
| `bash lab/turno.sh` | Minijuego para la segunda ruta. Solo necesitas leer y elegir opciones. |
| `bash lab/probar.sh --ruta1` | Tus retos del 1 al 8. |
| `bash lab/probar.sh --ruta2` | Tus retos del 9 al 16. |
| `bash lab/probar.sh --ruta3` | Tus retos del 17 al 24. También comprueba el contenido de los archivos. |
| `bash lab/capsula.sh` | Juego de recuperación de la ruta 3 con datos temporales. |
| `bash lab/guardia.sh` | Juego de decisiones para la cuarta ruta. |
| `bash lab/probar.sh --ruta4` | Tus ocho scripts del 25 al 32 con datos de aula. |
| `bash lab/probar.sh --todos` | Los treinta y dos archivos de mis-retos. Indica cuáles faltan. |
| `bash lab/probar.sh --referencia` | Las soluciones incluidas, independientemente de tus avances. |

La prueba compara el texto normal, los mensajes de error y el número que devuelve el programa. Por defecto verás una pista sobre el primer fallo de cada reto. Si quieres ver todas las diferencias, prueba `DETALLE=1 bash lab/probar.sh 2` para el segundo reto. Una línea que comienza con un guion en la comparación indica lo esperado. Un signo más muestra lo recibido. Los espacios y los saltos de línea cuentan. Si la sintaxis falla, corrígela antes de volver a intentar.

**Ejemplo.** Si Sol funciona y Luna Azul genera dos líneas, vuelve a la [clase de comillas](../clases/02.md). Si el último registro desaparece, revisa la [lectura con while](../clases/06.md).

El comprobador ejecuta Bash con tus permisos desde una carpeta temporal que contiene un archivo de prueba. El tiempo disponible es de tres segundos por caso. Esto ayuda a detectar bucles que no terminan. No aísla el programa del sistema. Usa tus propios ejercicios o soluciones que hayas revisado, sin sudo.

Cuando acabes, guarda un ejemplo adicional en la hoja de [la primera ruta](../ENTREGA.md) o [la segunda](../ENTREGA-2.md).

## Prácticas de automatización

La tercera ruta usa GNU tar, GNU coreutils y Bash 5 en Linux. Usa un directorio local que admita enlaces duros. Las pruebas crean notas ficticias en una carpeta temporal por caso. No modifican el crontab. En las clases 20, 22 y 24 se comprueban los archivos resultantes además de los mensajes.

[Entrega y ensayo del horario](../ENTREGA-3.md) · [Manual de GNU tar](https://www.gnu.org/software/tar/manual/) · [Calendario de usuario en Debian](https://manpages.debian.org/trixie/cron/crontab.5.en.html)

## Prácticas de administración

Usa Bash 5 y GNU Coreutils en Linux. Las pruebas de referencia utilizan datos ficticios. Para ver tus propias lecturas ejecuta `bash soluciones/32-turno.sh --local`. Si falta systemctl o no hay acceso al gestor de servicios, el estado puede aparecer como `?`.

Los retos 31 y 32 llaman a los anteriores. Conserva los nombres indicados en las clases dentro de la misma carpeta. Si te falta una pieza puedes ensayar con la versión completa en `soluciones`.

[Entrega final](../ENTREGA-4.md) · [GNU df](https://www.gnu.org/software/coreutils/manual/html_node/df-invocation.html) · [Memoria en Linux](https://man7.org/linux/man-pages/man5/proc_meminfo.5.html) · [systemctl en Debian](https://manpages.debian.org/trixie/systemd/systemctl.1.en.html) · [GNU timeout](https://www.gnu.org/software/coreutils/manual/html_node/timeout-invocation.html)
