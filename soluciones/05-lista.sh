#!/usr/bin/env bash
numero=0
for nombre in "$@"; do
    numero=$((numero + 1))
    printf '%d. %s\n' "$numero" "$nombre"
done
