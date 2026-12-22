#!/usr/bin/env bash
# /* GitHub: [@emanuup](https://github.com/emanuup) */  #
# Rofi Themes - Script para previsualizar y aplicar temas mediante la recarga en tiempo real de la configuración.

# --- Configuracion ---
ROFI_THEMES_DIR_CONFIG="$HOME/.config/rofi/themes"
ROFI_THEMES_DIR_LOCAL="$HOME/.local/share/rofi/themes"
ROFI_CONFIG_FILE="$HOME/.config/rofi/config.rasi"
ROFI_THEME_FOR_THIS_SCRIPT="$HOME/.config/rofi/config-rofi-theme.rasi" # Un tema de Rofi independiente para el selector en sí
IDIR="$HOME/.config/swaync/images"                                     # Para notificaciones

# --- Funciones Auxiliares ---

# Funciones para enviar notificaciones
notify_user() {
  notify-send -u low -i "$1" "$2" "$3"
}

# Función para aplicar el tema de Rofi seleccionado al archivo de configuración principal
apply_rofi_theme_to_config() {
  local theme_name_to_apply="$1"

  # Localiza la ruta del archivo del tema
  local theme_path
  if [[ -f "$ROFI_THEMES_DIR_CONFIG/$theme_name_to_apply" ]]; then
    theme_path="$ROFI_THEMES_DIR_CONFIG/$theme_name_to_apply"
  elif [[ -f "$ROFI_THEMES_DIR_LOCAL/$theme_name_to_apply" ]]; then
    theme_path="$ROFI_THEMES_DIR_LOCAL/$theme_name_to_apply"
  else
    notify_user "$IDIR/error.png" "Error" "No se encontró el archivo del tema: $theme_name_to_apply"
    return 1
  fi

  # Utiliza ~ para el directorio de inicio en la ruta de configuración.
  local theme_path_with_tilde="~${theme_path#$HOME}"

  # Crea un archivo temporal para editar la configuración de forma segura.
  local temp_rofi_config_file
  temp_rofi_config_file=$(mktemp)
  cp "$ROFI_CONFIG_FILE" "$temp_rofi_config_file"

  # Elimina cualquier entrada @theme existente
     sed -i -E '/^\s*@theme/d' "$temp_rofi_config_file"  #Eliminar los @theme anteriores 

  # Añade la nueva entrada @theme al final del archivo
  echo "@theme \"$theme_path_with_tilde\"" >>"$temp_rofi_config_file"

  # Sobrescribir el archivo de configuración original
  cp "$temp_rofi_config_file" "$ROFI_CONFIG_FILE"
  rm "$temp_rofi_config_file"

  # Elimina las líneas antiguas comentadas en el tema para evitar el desorden
  local max_lines=10
  local total_lines=$(grep -c '^//\s*@theme' "$ROFI_CONFIG_FILE")
  if [ "$total_lines" -gt "$max_lines" ]; then
    local excess=$((total_lines - max_lines))
    for ((i = 1; i <= excess; i++)); do
      sed -i '0,/^\s*\/\/@theme/s///' "$ROFI_CONFIG_FILE"
    done
  fi

  return 0
}

# --- Ejecucion del Script Principal ---

# Comprobar la existencia de los directorios y archivos necesarios
if [ ! -d "$ROFI_THEMES_DIR_CONFIG" ] && [ ! -d "$ROFI_THEMES_DIR_LOCAL" ]; then
  notify_user "$IDIR/error.png" "ERROR" "No se encontró el directorio de temas de Rofi."
  exit 1
fi

if [ ! -f "$ROFI_CONFIG_FILE" ]; then
  notify_user "$IDIR/error.png" "ERROR" "No se encontró el archivo de configuración de Rofi: $ROFI_CONFIG_FILE"
  exit 1
fi

# realizar una copia de seguridad del contenido de la configuración original
original_rofi_config_content_backup=$(cat "$ROFI_CONFIG_FILE")

# Generar una lista ordenada de los nombres de archivo de tema disponibles
mapfile -t available_theme_names < <((
  find "$ROFI_THEMES_DIR_CONFIG" -maxdepth 1 -name "*.rasi" -type f -printf "%f\n" 2>/dev/null
  find "$ROFI_THEMES_DIR_LOCAL" -maxdepth 1 -name "*.rasi" -type f -printf "%f\n" 2>/dev/null
) | sort -V -u)

if [ ${#available_theme_names[@]} -eq 0 ]; then
  notify_user "$IDIR/error.png" "Sin temas de Rofi" "No se encontraron archivos .rasi en los directorios de temas."
  exit 1
fi

# Identifica el tema actualmente activo para establecerlo como selección inicial.
current_selection_index=0
current_active_theme_path=$(grep -oP '^\s*@theme\s*"\K[^"]+' "$ROFI_CONFIG_FILE" | tail -n 1)
if [ -n "$current_active_theme_path" ]; then
  current_active_theme_name=$(basename "$current_active_theme_path")
  for i in "${!available_theme_names[@]}"; do
    if [[ "${available_theme_names[$i]}" == "$current_active_theme_name" ]]; then
      current_selection_index=$i
      break
    fi
  done
fi

# Bucle de previsualizacion 
while true; do
  theme_to_preview_now="${available_theme_names[$current_selection_index]}"

  # Aplicar el tema para previsualizar
  if ! apply_rofi_theme_to_config "$theme_to_preview_now"; then
    echo "$original_rofi_config_content_backup" >"$ROFI_CONFIG_FILE"
    notify_user "$IDIR/error.png" "Error de vista previa" "No se pudo aplicar $theme_to_preview_now. Se revirtió."
    exit 1
  fi

  # Prepara la lista de temas para rofi
  rofi_input_list=""
  for theme_name_in_list in "${available_theme_names[@]}"; do
    rofi_input_list+="$(basename "$theme_name_in_list" .rasi)\n"
  done
  rofi_input_list_trimmed="${rofi_input_list%\\n}"

  # Inicia Rofi y obtén la elección del usuario
  chosen_index_from_rofi=$(echo -e "$rofi_input_list_trimmed" |
    rofi -dmenu -i \
      -format 'i' \
      -p "Tema de Rofi" \
      -mesg " <span foreground='#F7F9F9'><b>NOTA</b> › Enter: previsualizar  |  Ctrl+S: aplicar y salir  |  Esc: cancelar</span>" \
      -config "$ROFI_THEME_FOR_THIS_SCRIPT" \
      -selected-row "$current_selection_index" \
      -kb-custom-1 "Control+s")

  rofi_exit_code=$?

  # Gestionar el código de salida de Rofi
  if [ $rofi_exit_code -eq 0 ]; then # Enter
    if [[ "$chosen_index_from_rofi" =~ ^[0-9]+$ ]] && [ "$chosen_index_from_rofi" -lt "${#available_theme_names[@]}" ]; then
      current_selection_index="$chosen_index_from_rofi"
    fi
  elif [ $rofi_exit_code -eq 1 ]; then # Escape
    notify_user "$IDIR/note.png" "Tema de Rofi" "Selección cancelada. Se restaura el tema original."
    echo "$original_rofi_config_content_backup" >"$ROFI_CONFIG_FILE"
    break
  elif [ $rofi_exit_code -eq 10 ]; then # Custom bind 1 (Ctrl+S)
    notify_user "$IDIR/ja.png" "Tema de Rofi aplicado" "$(basename "$theme_to_preview_now" .rasi)"
    break
  else # Error or unexpected exit code
    notify_user "$IDIR/error.png" "Error de Rofi" "Salida inesperada de Rofi ($rofi_exit_code). Se restaura."
    echo "$original_rofi_config_content_backup" >"$ROFI_CONFIG_FILE"
    break
  fi
done

exit 0
