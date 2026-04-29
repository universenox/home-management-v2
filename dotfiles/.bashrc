# ~/.bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# History settings
HISTSIZE=20000
HISTFILESIZE=20000
shopt -s histappend
shopt -s checkwinsize
shopt -s extglob
shopt -s checkjobs

# Source common shell config
[[ -f ~/.config/shell/common.sh ]] && source ~/.config/shell/common.sh

# Bash-specific config
[[ -f ~/.config/shell/bash.sh ]] && source ~/.config/shell/bash.sh

# Initialize tools
eval "$(starship init bash)"
eval "$(atuin init bash)"
eval "$(fzf --bash)"
eval "$(zoxide init bash)"
eval "$(direnv hook bash)"

# Environment variables
export EDITOR=hx
export VISUAL=hx
export BAT_THEME="gruvbox-dark"
export COLORTERM=truecolor  # for helix and st
