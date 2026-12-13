# Antes de escribir tu primer script

[Inicio](README.md) · [Clase 01](clases/01.md)

## Consigue una copia

En GitHub elige la rama `bash-journey-2027`, pulsa **Code → Download ZIP** y extrae el archivo. Entra en la carpeta que contiene README.md y lab. Abre una terminal allí. Si ya tienes Git, también puedes usar estas dos órdenes desde una carpeta donde quieras guardar el curso.

```sh
git clone --single-branch --branch bash-journey-2027 https://github.com/AngheloBR/bash-journey.git bash-journey-2027
cd bash-journey-2027
```

## Dale un nombre al servidor

Abre la carpeta extraída en tu gestor de archivos y elige **Abrir en terminal**. Si aparecen símbolos y un cursor que parpadea, ya puedes escribir. Copia solo esta línea y pulsa Enter.

```bash
bash lab/empezar.sh
```

Elige un apodo inventado o pulsa Enter para usar Luna Azul. Al final puedes escribir `s` para crear el primer archivo. Si ya existe, el programa lo conserva. Si prefieres empezar con una hoja en blanco, ejecuta `mkdir -p mis-retos` desde la carpeta del curso.

### ¿Algo se quedó a medias?

- **No encuentra lab/empezar.sh.** Escribe `ls`. Busca la carpeta `lab` junto al archivo `README.md`. Si solo ves otra carpeta con el nombre del curso, entra en ella y abre ahí la terminal.
- **Veo una pregunta y la terminal se detuvo.** Está esperando tu respuesta. Escribe la letra que prefieras y pulsa Enter. Puedes salir con Ctrl+C.
- **La pantalla está llena de texto y me perdí.** Escribe `clear` y pulsa Enter. Tus archivos seguirán donde estaban.

## Abre tu primer archivo

Abre la carpeta del curso en tu editor. Busca `mis-retos/01-etiqueta.sh`. Si lo creaste con el asistente encontrarás una orden y un comentario que empieza por `#`. Bash ignora ese comentario. Debajo va tu línea nueva. Guarda con Ctrl+S en VS Code.

[Continuar con la primera clase →](clases/01.md)

<details>
<summary>Herramientas y comprobaciones opcionales</summary>

Usamos Bash 5. Si normalmente utilizas Zsh, escribe `bash` una sola vez antes de practicar los ejemplos interactivos. El comprobador usa timeout, mktemp, cmp y diff. En Debian y Ubuntu, los paquetes correspondientes son bash, coreutils y diffutils. Puedes revisar los ejemplos incluidos con `bash lab/probar.sh --referencia`. Esa orden evalúa las soluciones del curso.

## Una costumbre útil

Desde la raíz, escribe `bash -n mis-retos/01-etiqueta.sh` después de guardar el primer archivo. Si no muestra errores, prueba `bash mis-retos/01-etiqueta.sh`. La primera orden revisa la sintaxis. La segunda ejecuta lo que escribiste. Usaremos Bash explícitamente porque algunas características del curso no funcionan en sh.

Si ves «No such file or directory», comprueba `pwd` y `ls mis-retos`. Si abriste una sesión Bash dentro de Zsh, al terminar puedes usar `exit` para volver.


</details>
