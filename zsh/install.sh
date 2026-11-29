#!/usr/bin/env bash
# Install oh-my-zsh + third-party plugins/theme and symlink zsh config.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if command -v brew >/dev/null; then
	brew bundle --file="$DOTFILES/Brewfile"
else
	echo "Homebrew not found; skipping Brewfile (install from https://brew.sh)" >&2
fi

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
	RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

clone() {
	[[ -d "$2" ]] || git clone --depth=1 "$1" "$2"
}
clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
clone https://github.com/romkatv/powerlevel10k "$ZSH_CUSTOM/themes/powerlevel10k"

for f in .zshenv .zprofile .zshrc .p10k.zsh; do
	[[ -e "$HOME/$f" && ! -L "$HOME/$f" ]] && mv "$HOME/$f" "$HOME/$f.bak"
	ln -sfn "$DOTFILES/zsh/$f" "$HOME/$f"
done

[[ -f "$HOME/.zshrc.local" ]] || cp "$DOTFILES/zsh/.zshrc.local.example" "$HOME/.zshrc.local"
