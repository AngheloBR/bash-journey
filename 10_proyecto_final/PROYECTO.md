# 🛡️ Proyecto Final — SysGuard

> Script de administración y monitoreo del sistema.  
> Pon en práctica todo lo aprendido en el curso en un solo script real.

---

## ¿Qué vas a construir?

**SysGuard** — un script bash de producción que administra y monitorea el sistema desde la terminal. Cuatro módulos, flags, colores, logging, paralelismo y manejo de errores.

---

## Requisitos técnicos

El script debe llamarse `sysguard.sh` y aceptar estos flags:

```
./sysguard.sh [opciones]

MÓDULOS:
  -m            Monitor del sistema
  -b <origen>   Backup de un directorio
  -s            Escaneo de puertos locales
  -r            Reporte completo

OPCIONES:
  -v            Verbose
  -d            Dry-run
  -h            Ayuda
```

---

## Módulos a implementar

### `-m` Monitor del sistema
- **CPU**: uso actual en %. Alerta en rojo si supera el 80%
- **Memoria**: uso en %. Alerta si supera el 85%
- **Disco**: uso por partición. Alerta si supera el 90%
- **Servicios**: verificar si están activos: `ssh`, `NetworkManager`, `cron`

### `-b <origen>` Backup
- Crear backup con `tar -czf` del directorio origen
- Nombre del archivo: `nombre_YYYYMMDD_HHMMSS.tar.gz`
- Guardar en `~/.sysguard/backups/`
- Verificar integridad del backup creado
- Rotación automática: máximo 5 backups por origen
- Con `-d`: mostrar qué haría sin ejecutar

### `-s` Escaneo de puertos
- Escanear estos puertos en `localhost`: 22, 80, 443, 3306, 5432, 8080, 8443
- Escaneo **en paralelo** con `&` + `wait`
- Usar `/dev/tcp` para las conexiones
- Mostrar tiempo total del escaneo

### `-r` Reporte completo
- Activa `-m` y `-s` automáticamente
- Guarda el reporte en `~/.sysguard/logs/reporte_YYYYMMDD_HHMMSS.txt`
- El archivo incluye: CPU, memoria, disco, top 5 procesos por CPU y RAM, red

---

## Requisitos de calidad

- `set -euo pipefail` al inicio
- `trap` para limpieza en EXIT e INT
- Logging a `~/.sysguard/logs/sysguard_YYYYMMDD_HHMMSS.log`
- Funciones con `local` en todas las variables internas
- Colores: verde (ok), amarillo (warn), rojo (alerta/error), cyan (separadores)
- Mensajes de error a `stderr`
- Función `die()` para errores fatales con exit code
- Validar argumentos requeridos antes de ejecutar
- Modo `dry-run` con `-d` en el módulo de backup

---

## Estructura sugerida

```bash
#!/usr/bin/env bash
set -euo pipefail

# === CONFIGURACIÓN ===
# constantes, colores, flags globales

# === UTILIDADES ===
# log(), die(), separador(), header(), cleanup()
# trap cleanup EXIT

# === MÓDULO MONITOR ===
# monitor_cpu(), monitor_memoria(), monitor_disco()
# monitor_servicios(), modulo_monitor()

# === MÓDULO BACKUP ===
# modulo_backup()

# === MÓDULO SCAN ===
# escanear_puerto(), modulo_scan()

# === MÓDULO REPORTE ===
# modulo_report()

# === PARSEO DE FLAGS ===
# getopts

# === MAIN ===
# llamada a módulos según flags
```

---

## Conceptos del curso que aplicas

| Módulo | Aplicado en |
|--------|-------------|
| 01 Fundamentos | shebang, echo, printf |
| 02 Variables | readonly, colores, export |
| 03 Control de flujo | if para umbrales, for para arrays |
| 04 Funciones | local, return codes, captura con $() |
| 05 Arrays y strings | arrays de servicios/puertos, expansión |
| 06 Archivos y texto | logging, heredoc, awk |
| 07 Procesos y señales | &, wait, trap EXIT e INT |
| 08 Scripting real | getopts, set -euo pipefail, die(), dry-run |
| 09 Automatización | estructura para cron, rotación de backups |

---

## Criterios de evaluación

- [ ] El script corre sin errores con cada flag por separado
- [ ] Los colores y alertas funcionan correctamente
- [ ] El backup crea el archivo y rota correctamente
- [ ] El escaneo corre en paralelo y muestra el tiempo
- [ ] El reporte se guarda en archivo
- [ ] Ctrl+C muestra mensaje limpio y no deja archivos temporales
- [ ] `-d` en backup no ejecuta nada real
- [ ] Sin argumentos muestra la ayuda

---

## Solución de referencia

Si te atascas puedes consultar la solución en [`solucion/sysguard.sh`](solucion/sysguard.sh).  
Intenta construirlo por tu cuenta primero — ese es el punto.
