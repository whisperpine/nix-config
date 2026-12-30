# Purpose: Configures interactive shells, including settings for prompts,
# aliases, keybindings, and plugins.

# When Loaded: Sourced for interactive shells (both login and non-login), but
# not for non-interactive shells or scripts.

# ----------- #
# keybindings
# ----------- #

# Ensure the edit-command-line widget is available.
autoload -U edit-command-line
zle -N edit-command-line
# Bind Ctrl+O to the edit the command (which functions like Ctrl+X Ctrl+E).
bindkey '^O' edit-command-line

# Bind Ctrl+P to the atuin widget.
bindkey '^P' atuin-up-search

# ------------------------ #
# atuin and autosuggestion
# ------------------------ #

# Make sure it's empty to be later set by atuin.
# shellcheck disable=SC2034
ZSH_AUTOSUGGEST_STRATEGY=()

# -------------------- #
# "Tab" key completion
# -------------------- #

# Make path completion case-insensitive.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# ----------- #
# zellij pane
# ----------- #

set_zellij_pane_title() {
  # Replace $HOME with ~ in the current directory path.
  local display_path="${PWD/#$HOME/~}"
  # Set terminal title to the directory name.
  echo -n -e "\033]0;${display_path}\007"
}

# `chpwd` is a zsh hook that triggered whenever the working directory changes.
add-zsh-hook chpwd set_zellij_pane_title
# `precmd` is a zsh hook that triggered before each prompt is displayed.
add-zsh-hook precmd set_zellij_pane_title

# ---------------------- #
# sops template env vars
# ---------------------- #

# Example: load dummy environment variables rendered by sops.templates.
if [[ -r /run/secrets/rendered/example-env ]]; then
  set -a
  source /run/secrets/rendered/env-from-sops-nix
  set +a
fi
