# PATH (matches ~/.bashrc, including ~/.local/bin for CLI tools)
case ":$PATH:" in
  *":$HOME/.local/bin:$HOME/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$HOME/bin:$PATH" ;;
esac

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# Completion
autoload -Uz compinit
compinit

# Default editor
export EDITOR="nvim"
export VISUAL="nvim"

# Starship prompt
eval "$(starship init zsh)"
