#!/usr/bin/env bash

DIR="$HOME/Pictures/Wallpapers"
STATE="$HOME/.cache/current_wallpaper"

# Busca imágenes (jpg, jpeg, png, webp) ordenadas
mapfile -t WALLS < <(find "$DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | sort)

if [ ${#WALLS[@]} -eq 0 ]; then
    exit 1
fi

# Lee el índice actual
INDEX=0
if [ -f "$STATE" ]; then
    CURRENT=$(cat "$STATE")
    for i in "${!WALLS[@]}"; do
        if [ "${WALLS[$i]}" = "$CURRENT" ]; then
            INDEX=$(( (i + 1) % ${#WALLS[@]} ))
            break
        fi
    done
fi

NEXT="${WALLS[$INDEX]}"
echo "$NEXT" > "$STATE"

# Aplica el nuevo fondo y cierra el anterior
pkill swaybg 2>/dev/null
swaybg -i "$NEXT" -m fill &
