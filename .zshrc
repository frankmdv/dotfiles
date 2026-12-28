# Download Znap, if it's not there yet.
[[ -r ~/.config/zsh/znap/znap.zsh ]] || git clone --depth 1 -- \
        https://github.com/marlonrichert/zsh-snap.git ~/.config/zsh/znap
source ~/.config/zsh/znap/znap.zsh  # Start Znap

# Znap plugins
znap source marlonrichert/zsh-autocomplete
znap source zsh-users/zsh-syntax-highlighting


export PATH="$HOME/.local/bin:$PATH"

# ZSH config
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnoster" # ZSH theme
plugins=(git) # ZSH plugins
source $ZSH/oh-my-zsh.sh

# User configuration
export EDITOR=/usr/bin/nvim



# Added by Antigravity CLI installer
export PATH="/home/frankmdv/.local/bin:$PATH"

# fzf: Ctrl+R historial, Ctrl+T archivos, Alt+C directorios
if (( $+commands[fzf] )) && [[ -r /usr/share/fzf/shell/key-bindings.zsh ]]; then
  source /usr/share/fzf/shell/key-bindings.zsh
fi

# zoxide: z <parte del nombre> salta a un directorio, zi elige de una lista
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
