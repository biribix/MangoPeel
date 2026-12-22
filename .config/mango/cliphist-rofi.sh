#!/usr/bin/env bash

# Directorio temporal para miniaturas
tmp_dir="/tmp/cliphist-thumbs"
rm -rf "$tmp_dir"
mkdir -p "$tmp_dir"

# Si se pasa un argumento, es lo que elegiste en Rofi -> copiarlo
if [ -n "$1" ]; then
  cliphist decode <<<"$1" | wl-copy
  exit 0
fi

# Generar la lista para Rofi con miniaturas para las imágenes
cliphist list | while IFS= read -r line; do
  if [[ "$line" == *"[[ binary data"* ]]; then
    id=$(cut -f1 <<<"$line")
    ext=$(echo "$line" | sed -n 's/.*binary data.*\b\(png\|jpg\|jpeg\|webp\|gif\)\b.*/\1/p')
    [ -z "$ext" ] && ext="png"
    thumb="$tmp_dir/${id}.${ext}"
    cliphist decode <<<"$line" >"$thumb"
    printf "%s\x00icon\x1f%s\n" "$line" "$thumb"
  else
    printf "%s\n" "$line"
  fi
done
