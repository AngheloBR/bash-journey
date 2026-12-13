#!/usr/bin/env bash
apodo() {
    local texto=$1
    printf '%s\n' "${texto,,}"
}
for nombre in "$@"; do
    clave=$(apodo "$nombre")
    printf '%s = %s\n' "$nombre" "$clave"
done
