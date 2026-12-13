#!/usr/bin/env bash
export LC_ALL=C
set -o pipefail
dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
if [[ $# == 1 && $1 == --demo ]]; then
    disco=$(printf '%s\n' 'Use%' '82%' | bash "$dir/25-disco.sh")
    memoria=$(printf 'MemTotal: 8000 kB\nMemAvailable: 4000 kB\n' | bash "$dir/26-memoria.sh")
    servicio=$(printf 'active\n' | bash "$dir/27-servicio.sh")
elif [[ $# == 1 && $1 == --local ]]; then
    disco=$(timeout -k 1s 2s df --output=pcent -- / 2>/dev/null | bash "$dir/25-disco.sh") || disco='?'
    memoria=$(bash "$dir/26-memoria.sh" 2>/dev/null < /proc/meminfo) || memoria='?'
    texto=$(timeout -k 1s 2s systemctl is-active systemd-journald.service 2>/dev/null)
    codigo=$?
    resultado=$(bash "$dir/29-espera.sh" "$codigo")
    servicio='?'
    if [[ $resultado == 'A TIEMPO' || $codigo == 3 ]]; then
        servicio=$(printf '%s\n' "$texto" | bash "$dir/27-servicio.sh")
    fi
else
    printf 'Formato inválido\n' >&2
    exit 64
fi
printf 'disco=%s\nmemoria=%s\nservicio=%s\n' "$disco" "$memoria" "$servicio"
