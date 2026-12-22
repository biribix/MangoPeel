#!/usr/bin/env bash

file=~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png

# Congela la pantalla en segundo plano
wayfreeze &
PID=$!
sleep 0.1

# Selecciona el área (si cancelas con Esc, sale sin guardar)
geom=$(slurp -b 141414aa -c 52796fff -s 00000000 -w 2)

# Descongela la pantalla
kill "$PID" 2>/dev/null

# Si seleccionaste un área, hace la captura, la copia y notifica
if [ -n "$geom" ]; then
    grim -g "$geom" "$file" && \
    wl-copy < "$file" && \
    notify-send -i "$file" "Captura guardada" "Copiada al portapapeles"
fi
