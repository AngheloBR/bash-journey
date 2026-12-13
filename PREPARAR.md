# Antes de escribir tu primer script

[Inicio](README.md) · [Clase 01](clases/01.md)

## Consigue una copia

En GitHub elige la rama `bash-journey-2027`, pulsa **Code → Download ZIP** y extrae el archivo. Entra en la carpeta que contiene README.md y lab. Abre una terminal allí. Si ya tienes Git, también puedes usar estas dos órdenes desde una carpeta donde quieras guardar el curso.

```sh
git clone --single-branch --branch bash-journey-2027 https://github.com/AngheloBR/bash-journey.git bash-journey-2027
cd bash-journey-2027
```

## Verifica las herramientas

Ejecuta una línea cada vez. Si tu terminal usa Zsh, escribe primero `bash` y pulsa Enter una sola vez. Es la misma sesión que usarás para la clase 01.

```bash
printf 'Bash %s\n' "$BASH_VERSION"
pwd
ls
mkdir -p mis-retos
bash lab/probar.sh --referencia
```

Esperamos Bash 5, la carpeta del curso y un resumen de pruebas correctas. El comprobador usa las herramientas GNU timeout, mktemp, cmp y diff. Si falta alguna, en Debian y Ubuntu revisa los paquetes bash, coreutils y diffutils. Los programas del curso no requieren acceso a internet ni sudo.

Abre la carpeta del curso en tu editor. Puedes usar VS Code, nano o el editor que prefieras. Crea tus archivos dentro de mis-retos y guárdalos en texto UTF-8 con finales de línea LF. Evita las comillas curvas de los procesadores de texto.

## Una costumbre útil

Desde la raíz, escribe `bash -n mis-retos/01-etiqueta.sh` después de guardar el primer archivo. Si no muestra errores, prueba `bash mis-retos/01-etiqueta.sh`. La primera orden revisa la sintaxis. La segunda ejecuta lo que escribiste. Usaremos Bash explícitamente porque algunas características del curso no funcionan en sh.

Si ves «No such file or directory», comprueba `pwd` y `ls mis-retos`. Si abriste una sesión Bash dentro de Zsh, al terminar puedes usar `exit` para volver.

[Escribir mi primera etiqueta →](clases/01.md)
