# Set essential environment variables
set -x N_PREFIX "$HOME/.n"

# Add paths to PATH
ёfish_add_path "$N_PREFIX/bin"

alias gw="./gradlew"
alias ll='ls -lahG'
alias cat='bat'

eval "$(/opt/homebrew/bin/brew shellenv)"

# Source all regular, readable files from ~/.dotconfigs/exports
set config_dir "$HOME/.dotconfigs/exports"
if test -d "$config_dir"
    for f in "$config_dir"/*
        # Only source regular, readable files
        if test -f "$f" -a -r "$f"
            source "$f"
        end
    end
end

pyenv init - fish | source
starship init fish | source

