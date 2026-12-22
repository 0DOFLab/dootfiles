#!/bin/sh

# Update PATH
[ -d "$HOME/.local/bin" ] && \
        SCRIPT_DIR=$(find -L $HOME/.local/bin -name ".git" -prune -o -type d -print) && \
        export PATH="$PATH:${SCRIPT_DIR//$'\n'/:}" 
[ -d "$HOME/.local/share/cargo/bin" ] && PATH=$PATH:$HOME/.local/share/cargo/bin
PATH=$PATH:$HOME/.local/bin

# Work stuff
[ -e "$HOME/.config/zsh/work_cfg" ] && source "$HOME/.config/zsh/work_cfg"

# Default Programs
export BROWSER="brave"
export EDITOR="nvim"
export LANG="en_US.UTF-8"
export PDF_READER="zathura"
export QT_QPA_PLATFORMTHEME=qt5ct
export TERMINAL="st"
export VIFMRC="~/.config/vifm/vifmrc"
export SUDO_ASKPASS="$HOME/code/scripts/dmenu/dmenupass"

# ~/ Clean Up

export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"

[ ! -d "$XDG_CACHE_HOME/zsh" ] && mkdir -p "$XDG_CACHE_HOME/zsh"

export XINITRC="$XDG_CONFIG_HOME/x11/xinitrc"

[ ! -d "$XDG_CACHE_HOME/x11" ] && mkdir -p "$XDG_CACHE_HOME/x11"
export XAUTHORITY="$XDG_CACHE_HOME/x11/xauthority"

export SNAP_USER_DATA="$XDG_CONFIG_HOME/snap/"
export SNAP_USER_COMMON="$XDG_CONFIG_HOME/snap/"

export CARGO_HOME="$XDG_DATA_HOME/cargo"
# export CUDA_CACHE_PATH="$HOME/.cache/nv"
export GNUPGHOME="$XDG_DATA_HOME/.gnupg"
export NOTMUCH_CONFIG="$XDG_CONFIG_HOME/notmuch/notmuchrc"
export NPM_CONFIG_USERCONFIG="$HOME/.config/npm/npmrc"
export PASSWORD_STORE_DIR="$HOME/.local/share/password-store"
export RUSTUP_HOME="$HOME/.local/share/rustup"
export SSB_HOME="$XDG_DATA_HOME/zoom"
export TERMINFO="$XDG_DATA_HOME/terminfo"
export TERMINFO_DIRS="$XDG_DATA_HOME/terminfo:/usr/share/terminfo"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh/"

export LESSHISTFILE="-"

export _JAVA_AWT_WM_NONREPARENTING=1 # <-- So matlab will load
export _JAVA_OPTIONS=-Djava.util.prefs.userRoot=$HOME/.config/java

# Ollama
export OLLAMA_HOST=http://chungo:11434

# Gitea / Github / Gitlab CLI tool completion
[ command -v tea &>/dev/null ] && source <(tea completion zsh)

# Execute X if it is not running
# [ ! -z $(command -v startx) ] && startx ${XINITRC}
