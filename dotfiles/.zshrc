# ~/.zshrc

# Disable global rcs
setopt no_global_rcs

# History settings
HISTFILE=~/.zsh_history
HISTSIZE=20000
SAVEHIST=20000
setopt append_history
setopt hist_ignore_all_dups
setopt interactive_comments

# Completion
autoload -Uz compinit
compinit

# Load zsh plugins from nix environment
PLUGIN_DIR="$HOME/.nix-profile/share/zsh/plugins"

if [[ -d "$PLUGIN_DIR" ]]; then
    # Load each plugin
    for plugin in autosuggestions fast-syntax-highlighting nix-shell you-should-use fzf-tab; do
        for init in "$PLUGIN_DIR/$plugin"/*.plugin.zsh "$PLUGIN_DIR/$plugin"/*.zsh; do
            [[ -f "$init" ]] && source "$init" && break
        done
    done

    # Nix completions (special case - uses fpath)
    [[ -d "$PLUGIN_DIR/nix-zsh-completions" ]] && \
        fpath=("$PLUGIN_DIR/nix-zsh-completions" $fpath)

    # Configure autosuggestions
    export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
fi

# Source common shell config
[[ -f ~/.config/shell/common.sh ]] && source ~/.config/shell/common.sh

# Zsh-specific config
[[ -f ~/.config/shell/zsh.sh ]] && source ~/.config/shell/zsh.sh

# Initialize tools
eval "$(starship init zsh)"
eval "$(atuin init zsh)"
eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"

# Environment variables
export EDITOR=hx
export VISUAL=hx
export BAT_THEME="gruvbox-dark"
export COLORTERM=truecolor  # for helix and st

# Accept autosuggest with ctrl+space
bindkey '^ ' autosuggest-accept
