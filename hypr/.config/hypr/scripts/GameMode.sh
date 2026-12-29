#!/usr/bin/env bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  ##
# Game Mode. Turning off all animations

notif="$HOME/.config/swaync/images/ja.png"
SCRIPTSDIR="$HOME/.config/hypr/scripts"


HYPRGAMEMODE=$(hyprctl -j getoption animations:enabled | jq -r '.bool // .int')
if [ "$HYPRGAMEMODE" = true ] || [ "$HYPRGAMEMODE" = 1 ] ; then
    hyprctl eval 'hl.config({ animations = { enabled = false }, decoration = { rounding = 0, shadow = { enabled = false }, blur = { enabled = false } }, general = { gaps_in = 0, gaps_out = 0, border_size = 1 } }) hl.window_rule({ match = { class = ".*" }, opacity = "1 override 1 override 1 override" })'
    awww kill 
    notify-send -e -u low -i "$notif" " Gamemode:" " enabled"
    sleep 0.1
    exit
else
	awww-daemon --format xrgb >/dev/null 2>&1 &
	sleep 0.5
	awww img "$HOME/.config/rofi/.current_wallpaper"
	${SCRIPTSDIR}/Wallustawww.sh
	sleep 0.5
  hyprctl reload
	${SCRIPTSDIR}/Refresh.sh	 
    notify-send -e -u normal -i "$notif" " Gamemode:" " disabled"
    exit
fi
hyprctl reload
