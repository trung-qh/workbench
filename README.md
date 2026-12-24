# workbench

Personal cross-platform dotfiles for Linux and macOS.

## Contents
- `zsh/.zshrc` — zsh shell configuration and Starship init
- `starship/starship.toml` — Pastel Powerline preset with TokyoNight Night palette
- `ghostty/config.ghostty` — Ghostty terminal configuration (`TokyoNight Night`)
- `nvim/` — Neovim configuration (including `lazy-lock.json`)
- `Pictures/Wallpapers/` — Wallpapers
- `install.sh` — Copies configs into place on Linux or macOS

## Usage
```bash
# Preview changes without modifying anything
./install.sh --dry-run

# Apply configs to your system
./install.sh
```

| Config | Linux | macOS |
| :--- | :--- | :--- |
| `zsh/.zshrc` | `~/.zshrc` | `~/.zshrc` |
| `starship/starship.toml` | `~/.config/starship.toml` | `~/.config/starship.toml` |
| `ghostty/config.ghostty` | `~/.config/ghostty/config.ghostty` | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |
| `nvim/` | `~/.config/nvim/` | `~/.config/nvim/` |
| `Pictures/Wallpapers/` | `~/Pictures/Wallpapers/` | `~/Pictures/Wallpapers/` |

Existing files that differ are automatically backed up with a `.bak.<timestamp>` suffix.
