#!/usr/bin/env bash
set -e

DOTFILES_DIR="$HOME/dotfiles"
cd "$DOTFILES_DIR"

declare -A TARGETS=(
  ["kitty"]="$HOME/.config/kitty"
  ["nvim"]="$HOME/.config/nvim"
  ["tmux"]="$HOME"
  ["zsh"]="$HOME"
)

for pkg in "${!TARGETS[@]}"; do
  if [ -d "$pkg" ]; then
    target="${TARGETS[$pkg]}"
    mkdir -p "$target"
    stow -R -t "$target" "$pkg"
    echo "[OK] $pkg -> $target"
  fi
done


FF_PROFILE=$(find "$HOME/.config/mozilla/firefox" -maxdepth 1 -type d -name "*.default-release" | head -n 1)
if [ -d "firefox" ] && [ -n "$FF_PROFILE" ]; then
  stow -R -t "$FF_PROFILE" firefox
  echo "[OK] firefox -> $FF_PROFILE"
else
  echo "[SKIP] Không tìm thấy thư mục firefox hoặc profile *.default-release"
fi
