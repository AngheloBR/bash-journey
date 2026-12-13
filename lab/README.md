# Cómo comprobar tus scripts

[Inicio](../README.md) · [Preparación](../PREPARAR.md)

Si acabas de llegar, prueba `bash lab/empezar.sh`. Cuando tengas tu propio archivo, elige una de estas órdenes en la carpeta principal.

| Orden | Qué comprueba |
|---|---|
| `bash lab/probar.sh 2` | Tu archivo mis-retos/02-nombre.sh. Cambia el número por otro entre 1 y 16. |
| `bash lab/turno.sh` | Minijuego para la segunda ruta. Solo necesitas leer y elegir opciones. |
| `bash lab/probar.sh --ruta1` | Tus retos del 1 al 8. |
| `bash lab/probar.sh --ruta2` | Tus retos del 9 al 16. |
| `bash lab/probar.sh --todos` | Los dieciséis archivos de mis-retos. Indica cuáles faltan. |
| `bash lab/probar.sh --referencia` | Las soluciones incluidas, independientemente de tus avances. |

La prueba compara el texto normal, los mensajes de error y el número que devuelve el programa. Por defecto verás una pista sobre el primer fallo de cada reto. Si quieres ver todas las diferencias, prueba `DETALLE=1 bash lab/probar.sh 2` para el segundo reto. Una línea que comienza con un guion en la comparación indica lo esperado. Un signo más muestra lo recibido. Los espacios y los saltos de línea cuentan. Si la sintaxis falla, corrígela antes de volver a intentar.

**Ejemplo.** Si Sol funciona y Luna Azul genera dos líneas, vuelve a la [clase de comillas](../clases/02.md). Si el último registro desaparece, revisa la [lectura con while](../clases/06.md).

El comprobador ejecuta Bash con tus permisos desde una carpeta temporal que contiene un archivo de prueba. El tiempo disponible es de tres segundos por caso. Esto ayuda a detectar bucles que no terminan. No aísla el programa del sistema. Usa tus propios ejercicios o soluciones que hayas revisado, sin sudo.

Cuando acabes, guarda un ejemplo adicional en la hoja de [la primera ruta](../ENTREGA.md) o [la segunda](../ENTREGA-2.md).
