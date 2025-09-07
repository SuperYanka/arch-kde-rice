# --- Zsh базовая настройка ---
export EDITOR=nano
export WEATHER_LOC="Kyiv"

### ——— БАЗА ZSH ———
autoload -Uz compinit
compinit

# Подсветка и «призрак» серым
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
bindkey '^ ' autosuggest-accept
bindkey '^[[C' forward-char

# Меню снизу (zsh-autocomplete) — из GitHub
source ~/.zsh-autocomplete/zsh-autocomplete.plugin.zsh
zstyle ':autocomplete:*' widget-style menu-select
zstyle ':autocomplete:*' fzf-completion yes

# FZF: история и дополнения
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh
export FZF_DEFAULT_OPTS="--layout=reverse --border --height=40%"

# Маленькие статусные вкусности (по желанию)
# Память/температура — пригодится летсплейщице
# (для sensors сделай одноразово: sudo sensors-detect)
MEMFMT='[ ${$(free -h | awk "/Mem:/{print \$3\"/\"\$2}")}]'
cpu_temp() { sensors | awk '/Tctl:/{print $2; exit}' }
PROMPT='%F{cyan}%B➤%b%f '

# Чтобы PATH не путался (обычно уже ок)
typeset -U path PATH


export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \
  --color=fg:#e0e0e0,bg:#0a0a1a,hl:#ff4da6 \
  --color=fg+:#e6faff,bg+:#1a1a2f,hl+:#d580ff \
  --color=border:#3a3a55,info:#66ccff,prompt:#00ffe1,pointer:#ff4da6,marker:#00ffe1,spinner:#d580ff"

alias ua='z /home/superyanka/Documents/WORK/uastal/ && source .venv/bin/activate'

un7z() {
  local file="$1"
  local path="$HOME/Downloads/$file"
  local base="${file%.*}"
  if [[ -f "$path" ]]; then
    /usr/bin/7z x "$path" -o"$HOME/Downloads/$base"
  else
    echo "Файл $path не найден."
  fi
}



# Starship (должен быть в самом конце)
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(zoxide init zsh)"
alias cat='bat --style=plain'
alias ls='lsd'
alias ll='lsd -l'
alias lt='lsd --tree'
export PATH="$HOME/.local/bin:$PATH"
