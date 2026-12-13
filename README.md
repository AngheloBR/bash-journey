# Bash Journey 2027

**¿Cómo llamarías a tu primer servidor?** Al nuestro le pusimos Luna Azul. Enseguida te vas a encontrar con un problema muy de Bash. A veces cree que son dos servidores. 🙃

## Prueba algo ahora

Si tienes una terminal abierta, copia esta línea, pulsa Enter y cambia Luna Azul por un apodo.

```bash
printf 'Hola, %s 👋\n' 'Luna Azul'
```

¿Apareció tu saludo? Acabas de usar una plantilla. El `%s` marca dónde va el nombre y `\n` hace que el cursor baje a la línea siguiente.

**¿Estás en el celular?** Intenta adivinar qué saldrá aquí. Puedes resolverlo en esta misma página.

```bash
printf '<%s>\n' 'Luna Azul'
```

<details>
<summary>¿Una etiqueta o dos? Toca para descubrirlo</summary>

Sale una sola etiqueta, `<Luna Azul>`. Las comillas mantienen las palabras juntas. Si las quitas en este ejemplo, printf recibe dos nombres y vuelve a usar la plantilla. ¡Ya tienes la pista para la segunda clase!

</details>

## ¿Por dónde quieres seguir?

- **[Es mi primera vez en una terminal](PREPARAR.md)** · Descarga el curso y crea tu primera etiqueta paso a paso.
- **[Quiero leer desde el celular](clases/01.md)** · En cada clase hay una pregunta que puedes resolver sin instalar nada.
- **[Ya tengo mi copia](lab/README.md)** · Escribe `bash lab/empezar.sh` para probar la bienvenida interactiva.
- **[Quiero volver al proyecto](clases/08.md)** · Convierte los mensajes de un servidor en un informe.

No necesitas terminar todo hoy. Con una clase y un ejemplo propio ya tienes algo que probar mañana.

![Del primer mensaje de un servidor al informe final](arte/00.svg)

## Primera ruta · De una etiqueta a un informe

Aprende desde cero en español con Bash 5 en Debian, Ubuntu o Fedora. Funciona sin conexión una vez descargado. No requiere permisos de administrador. Si normalmente usas Zsh, inicia Bash para los ejemplos.

| Clase | Lo que podrás hacer |
|---|---|
| [01 · La terminal que te contesta](clases/01.md) | Imprime una etiqueta de dos líneas. |
| [02 · Un nombre que viaja entero](clases/02.md) | Recibe un argumento y conserva todos sus caracteres. |
| [03 · Lee sin perder espacios](clases/03.md) | Lee lo que alguien escribió, incluidos los espacios. |
| [04 · Decide y explica el fallo](clases/04.md) | Distingue un nombre válido de un dato ausente. |
| [05 · Una vuelta por cada servidor](clases/05.md) | Procesa tantos nombres como recibas. |
| [06 · Un archivo que termina sin Enter](clases/06.md) | Cuenta registros completos e incompletos. |
| [07 · Separa mensajes con una función](clases/07.md) | Guarda los errores en orden. |
| [08 · Proyecto · El parte del turno](clases/08.md) | Resume los errores y avisos del turno. |

## Cómo practicar

1. Predice qué va a imprimir el ejemplo antes de ejecutarlo.
2. Escribe el reto en tu carpeta personal de ejercicios. Las pruebas nunca sustituyen tu archivo.
3. Corrige un fallo por vez y guarda un ejemplo que antes fallaba.
4. Al terminar, compara tu solución y explica por qué funciona.

El proyecto incluye un [registro de ejemplo](datos/turno.txt) con cuatro mensajes. El último termina sin salto de línea. ¿Será capaz tu script de contar los cuatro?

**[Guía de entrega](ENTREGA.md)** · [Manual de GNU Bash](https://www.gnu.org/software/bash/manual/bash.html) · [Licencia MIT](LICENSE) · [AngheloBR](https://github.com/AngheloBR)
