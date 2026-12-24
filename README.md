# workbench

Personal cross-platform dotfiles for Linux and macOS.

## Contents
- `zsh/.zshrc` — zsh shell configuration and Starship init
- `starship/starship.toml` — Pastel Powerline preset with TokyoNight Night palette
- `ghostty/config.ghostty` — Ghostty terminal configuration (`TokyoNight Night`)
- `yazi/` — Yazi file manager openers & keymap (`e` opens any file in Neovim)
- `nvim/` — Neovim configuration (including `lazy-lock.json`)
- `Pictures/Wallpapers/` — Wallpapers
- `pipewire/pipewire.conf.d/` — Standalone PipeWire Dolby Atmos smart filter for ThinkPad T14 Gen 7 AMD (`17aa:5144`, `ALC257`, Linux-only)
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
| `yazi/` | `~/.config/yazi/` | `~/.config/yazi/` |
| `nvim/` | `~/.config/nvim/` | `~/.config/nvim/` |
| `Pictures/Wallpapers/` | `~/Pictures/Wallpapers/` | `~/Pictures/Wallpapers/` |
| `pipewire/pipewire.conf.d/` | `~/.config/pipewire/pipewire.conf.d/` | *(skipped)* |

> On Fedora/Linux, the PipeWire Dolby filter requires `pipewire-module-filter-chain-lv2` and `lsp-plugins-lv2` (`sudo dnf install --setopt=install_weak_deps=False pipewire-module-filter-chain-lv2 lsp-plugins-lv2`).

Existing files that differ are automatically backed up with a `.bak.<timestamp>` suffix.
