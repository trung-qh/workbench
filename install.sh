#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS="$(uname -s)"
DRY_RUN=0

usage() {
  cat <<EOF
Usage: $(basename "$0") [--dry-run]

Copies configs from this repository to their expected locations on Linux or macOS.
Existing files that differ are backed up with a .bak.<timestamp> suffix.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY_RUN=1 ;;
    --help|-h) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage >&2; exit 1 ;;
  esac
done

case "$OS" in
  Linux)
    GHOSTTY_DIR="$HOME/.config/ghostty"
    ;;
  Darwin)
    GHOSTTY_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
    ;;
  *)
    echo "Unsupported OS: $OS" >&2
    exit 1
    ;;
esac

STAMP="$(date +%Y%m%d-%H%M%S)"

copy_file() {
  local src="$1"
  local dst="$2"

  if [[ -f "$dst" ]] && cmp -s "$src" "$dst"; then
    echo "unchanged: $dst"
    return
  fi

  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "would copy: $src -> $dst"
    return
  fi

  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" ]]; then
    cp -a "$dst" "${dst}.bak.${STAMP}"
    echo "backed up: ${dst}.bak.${STAMP}"
  fi
  cp "$src" "$dst"
  echo "copied: $src -> $dst"
}

copy_dir() {
  local src="$1"
  local dst="$2"

  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "would sync dir: $src/ -> $dst/"
    return
  fi

  mkdir -p "$dst"
  cp -a "$src"/. "$dst"/
  echo "synced dir: $src/ -> $dst/"
}

echo "Detected OS: $OS"
copy_file "$REPO_DIR/zsh/.zshrc" "$HOME/.zshrc"
copy_file "$REPO_DIR/starship/starship.toml" "$HOME/.config/starship.toml"
copy_file "$REPO_DIR/ghostty/config.ghostty" "$GHOSTTY_DIR/config.ghostty"
copy_dir  "$REPO_DIR/yazi" "$HOME/.config/yazi"
copy_dir  "$REPO_DIR/nvim" "$HOME/.config/nvim"
copy_dir  "$REPO_DIR/Pictures/Wallpapers" "$HOME/Pictures/Wallpapers"
echo "Done."
