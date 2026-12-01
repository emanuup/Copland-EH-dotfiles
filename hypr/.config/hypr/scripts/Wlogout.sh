#!/usr/bin/env bash
# Menú de apagado (wlogout) con 5 tarjetas
# Basado en el script de JaKooLit; los márgenes ahora son proporcionales a la pantalla

# Si ya está abierto, lo cierra (así el mismo atajo abre y cierra el menú)
if pgrep -x "wlogout" > /dev/null; then
    pkill -x "wlogout"
    exit 0
fi

# Ancho, alto y escala del monitor enfocado
read -r ancho alto escala < <(hyprctl -j monitors | jq -r '.[] | select(.focused==true) | "\(.width) \(.height) \(.scale)"')

# Márgenes: 37.5% del alto lógico arriba y abajo, 10% del ancho lógico a cada lado
# El tamaño lógico es el tamaño real dividido por la escala (wlogout trabaja en píxeles lógicos)
margen_v=$(awk "BEGIN {printf \"%.0f\", ($alto / $escala) * 0.375}")
margen_h=$(awk "BEGIN {printf \"%.0f\", ($ancho / $escala) * 0.10}")

wlogout --protocol layer-shell -b 5 -c 0 -r 0 \
    -T "$margen_v" -B "$margen_v" -L "$margen_h" -R "$margen_h" &
