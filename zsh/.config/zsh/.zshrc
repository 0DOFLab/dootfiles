#!/bin/zsh
#===============================================#
#   Alex's config for the Zoomer Shell          #
#  _________  _   _ ____   ____                 #
# |__  / ___|| | | |  _ \ / ___|                #
#   / /\___ \| |_| | |_) | |                    #
#  / /_ ___) |  _  |  _ <| |___                 #
# /____|____/|_| |_|_| \_\\____|                #
#===============================================#

#===============================================================================#
# TMUXIFY THE SESSION
#===============================================================================#
# if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
#    # Unique session name per terminal (e.g. tty-12345)
#    _tmux_session="tty-$$"
#
#    # Create a detached session so the shell isn't blocked
#    tmux new-session -d -s "$_tmux_session"
#
#    # When this shell exits (window closed), kill the session
#    trap 'tmux kill-session -t "$_tmux_session"' EXIT
#
#    # Attach to the session (this blocks until you detach or close the window)
#    tmux attach-session -t "$_tmux_session"
# fi

#===============================================================================#
# ZSH CONFIGURATION
#===============================================================================#
setopt autocd                                                                   # Auto CD
setopt autopushd                                                                # Auto pushd
bindkey -e                                                                      # Emacs Keys

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE="${HOME}/.cache/zsh/history"
setopt inc_append_history

#===============================================================================#
# FILES TO SOURCE
#===============================================================================#
[ -e "$HOME/.config/zsh/aliasrc" ] && source "$HOME/.config/zsh/aliasrc"

#===============================================================================#
# Prompt
#===============================================================================#
function precmd()
{
    export PROMPT=$'$fg[green]%B[%@ ]%b : %U$fg[cyan]${HOST}@%d%u$fg[white] \n❯ '
}

# Enable colors and change prompt:
autoload -U colors && colors
autoload -Uz vcs_info

precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst
RPROMPT=\$vcs_info_msg_0_
zstyle ':vcs_info:git:*' formats "(%b)"

# Basic auto/tab complete:
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
fpath=(~/.config/zsh/zfunc $fpath)
compinit
_comp_options+=(globdots) # Include hidden files.

#===============================================================================#
# FUNCTIONS
#===============================================================================#

##------------------------------------------------------------------------------
# Jump to previously accessed directory
cdh()
{
    val=""
    dirs -v
    vared -p "Enter number: " -c val
    pushd "+${val}"
}

##------------------------------------------------------------------------------
# Run `ls` after every cd
chpwd() { ls -l --color=auto }

##------------------------------------------------------------------------------
# Fix the delete key
fixdel() {
   if [[ -n "${terminfo[kdch1]}" ]]; then
      bindkey "${terminfo[kdch1]}" delete-char
   else
      bindkey "^[[3~" delete-char
   fi
}

#===============================================================================#
# PALEOFETCH
#===============================================================================#
[ ! -z $(command -v paleofetch) ] && paleofetch

#===============================================================================#
# PLUGGINS
# - Should be Last
#===============================================================================#

fixdel

autoload -Uz zmv

# Load zsh-syntax-highlighting; should be last.
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
