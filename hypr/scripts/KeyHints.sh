#!/usr/bin/env bash
#!/usr/bin/env bash
# GDK BACKEND. Cambiá a wayland o x11 si hay problemas
BACKEND=wayland
# Verificar si rofi o yad están corriendo y cerrarlos
if pidof rofi > /dev/null; then
  pkill rofi
fi
if pidof yad > /dev/null; then
  pkill yad
fi
# Abrir yad con ancho y alto calculados
GDK_BACKEND=$BACKEND yad \
    --center \
    --title="Hoja de Atajos" \
    --no-buttons \
    --list \
    --column=Tecla: \
    --column=Descripción: \
    --column=Comando: \
    --timeout-indicator=bottom \
"ESC" "Cerrar esta app" "" " = " "SUPER KEY (Windows Key Button)" "(SUPER KEY)" \
" SHIFT K" "Buscar atajos" "(Buscar todos los atajos via rofi)" \
" SHIFT E" "Menú de configuración Hyprland" "" \
"" "" "" \
" enter" "Terminal" "(kitty)" \
" SHIFT enter" "Terminal despegable" " Q para cerrar" \
" B" "Abrir navegador" "(Navegador por defecto)" \
" A" "Vista General del escritorio" "(AGS - si opta por instalar)" \
" D" "Lanzador de aplicaciones" "(rofi-wayland)" \
" E" "Abrir gestor de archivos" "(Yazi)" \
" S" "Búsqueda web con rofi" "(rofi)" \
" T" "Cambia de Tema global" "(rofi)" \
" Q" "Cerrar ventana activa" "(No mata el proceso)" \
" Shift Q " "Termina proceso Activo" "(Si mata el proceso)" \
" ALT mouse scroll Arriba/Abajo   " "Zoom del escritorio" "Lupa del escritorio" \
" Alt V" "Gestor de portapapeles" "(cliphist)" \
" W" "Elegir wallpaper" "(Menú de Wallpapers)" \
" Shift W" "Efectos de wallpaper" "(imagemagick + awww ojo en CachyOS es awww)" \
"CTRL ALT W" "Wallpaper Aleatorio" "(via awww)" \
" CTRL ALT B" "Mostrar/Ocultar Waybar" "waybar" \
" CTRL B" "Elegir estilo de waybar" "(Estilos de waybar)" \
" ALT B" "Elegir diseño de waybar" "(waybar Diseño)" \
" ALT R" "Recargar waybar/Swaync/Rofi" "!REVISAR LAS NOTIFICACIONES PRIMERO!" \
" SHIFT N" "Abrir panel de notificaciones" "Centro de Notificaciones Swaync" \
" Print" "Captura de pantalla" "(grim)" \
" Shift Print" "Captura de pantalla de región" "(grim + slurp)" \
" Shift S" "Captura de región" "(swappy)" \
" CTRL Print" "Captura con timer de 5 segundos " "(grim)" \
" CTRL SHIFT Print" "Captura con timer de 10 segundos" "(grim)" \
"ALT Print" "Captura ventana activa" "solo ventana activa" \
"CTRL ALT P" "Menú de apagado" "(wlogout)" \
"CTRL ALT L" "Bloquear pantalla" "(hyprlock)" \
"CTRL ALT Del" "Salir de hyprland" "(NOTE: Saldra inmediatamente de hyprland)" \
" SHIFT F" "Pantalla completa" "Activa/desactiva pantalla completa" \
" CTL F" "Pantalla completa falsa" "Activa/desactiva pantalla completa falsa" \
" ALT L" "Alternar diseño Dwindle/Master" "Diseño de Hyprland" \
" SPACEBAR" "Alternar Flotante" "Ventana individual" \
" ALT SPACEBAR" "Todas las ventanas Flotantes" "todas las ventanas" \
" ALT O" "Alternas Desenfoque" "desenfoque normal o reducido" \
" CTRL O" "Alternar Opacidad Activada o Desactivada" "solo en la ventana activa" \
" Shift A" "Menú de Animaciones" "Elegir Animaciones via rofi" \
" CTRL R" "Menú de temas rofi" "Elegir Temas via rofi" \
" CTRL Shift R" "Menú de Temas Rofi v2" "Selector de Temas Modificado" \
" SHIFT G" "Modo de juego Activa/Desactiva todas las animaciones" "toggle" \
" ALT E" "Emoticonos rofi" "Emoticono" \
" H" "Abrir esta hoja de atajos" "" \
"" "" "" \
