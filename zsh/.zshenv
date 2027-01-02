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
export LS_COLORS="rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=01;37;41:su=37;41:sg=30;43:ca=30;41:tw=30;42,:ow=34;47:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=01;36:*.au=01;36:*.flac=01;36:*.m4a=01;36:*.mid=01;36:*.midi=01;36:*.mka=01;36:*.mp3=01;36:*.mpc=01;36:*.ogg=01;36:*.ra=01;36:*.wav=01;36:*.oga=01;36:*.opus=01;36:*.spx=01;36:*.xspf=01;36:"


export LESSHISTFILE="-"

export _JAVA_AWT_WM_NONREPARENTING=1 # <-- So matlab will load
export _JAVA_OPTIONS=-Djava.util.prefs.userRoot=$HOME/.config/java

# Ollama
export OLLAMA_HOST=http://chungo:11434

# Gitea / Github / Gitlab CLI tool completion
[ command -v tea &>/dev/null ] && source <(tea completion zsh)

# ~/.zprofile  (or keep it in .zshenv if your login shell is zsh)

# Only run on the primary VT, when no X session exists, and not inside SSH, tmux, or containers.
if [[ -o interactive ]] &&
   [ -z "$DISPLAY" ] &&
   [ -z "$SSH_CONNECTION" ] &&
   [ -z "$TMUX" ] &&
   [ "${XDG_VTNR:-0}" -eq 1 ] &&
   [ ! -f /.dockerenv ] &&
   ! grep -qi 'microsoft\|wsl' /proc/version 2>/dev/null
then
  # If startx is available, replace the shell with X.
  if [ -x "$(command -v startx)" ]; then
    exec startx "$XINITRC"
  fi
fi
