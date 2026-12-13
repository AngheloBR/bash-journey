#!/usr/bin/env bash
total=0
while IFS= read -r linea || [[ -n $linea ]]; do
    total=$((total + 1))
done
printf 'Registros: %d\n' "$total"
