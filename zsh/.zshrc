# Si venías de Bash quizás necesitas cambiar tu $PATH
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Carpeta de instalación de Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

# Tema visual de la terminal
ZSH_THEME="frisk"

# Plugins activos
plugins=(
    git                     # Comandos cortos para Git
    archlinux               # Comandos cortos para pacman/yay
    zsh-autosuggestions     # Sugerencias automáticas mientras escribes
    zsh-syntax-highlighting # Resaltado de sintaxis en la terminal
)

# Carga Oh My Zsh
source $ZSH/oh-my-zsh.sh

# Ver comandos del plugin archlinux:
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/archlinux

# ---- Pokemon colorscripts con Fastfetch ----
# Página del proyecto: https://gitlab.com/phoneybadger/pokemon-colorscripts
#pokemon-colorscripts --no-title -s -r #sin fastfetch (desactivado)
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# Solo fastfetch sin pokemon (desactivado)
#fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# ---- Aliases para el comando ls usando lsd ----
alias ls='lsd'        # ls normal con íconos
alias l='ls -l'       # lista detallada
alias la='ls -a'      # muestra archivos ocultos
alias lla='ls -la'    # lista detallada con ocultos
alias lt='ls --tree'  # vista en árbol de carpetas

# ---- FZF — buscador difuso con Ctrl+R para historial ----
source <(fzf --zsh)

# ---- Historial de comandos ----
HISTFILE=~/.zsh_history   # Archivo donde se guarda el historial
HISTSIZE=10000             # Máximo de comandos en memoria
SAVEHIST=10000             # Máximo de comandos guardados en disco
setopt appendhistory       # Agrega al historial en vez de sobreescribirlo

# Comando para ver specs con pokemon o otro 
#alias specs='pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -'

#Editor de texto
export EDITOR=nano


# Configuración propia de esta máquina (no va al repo)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

specs() {
  local c=compact
  [ -f ~/.config/fastfetch/bocchi.png ] && c=bocchi
  fastfetch -c ~/.config/fastfetch/config-$c.jsonc
}
