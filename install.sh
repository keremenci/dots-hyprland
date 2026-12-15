#!/usr/bin/env bash
# Symlink everything under home/ into $HOME. Existing files are moved to *.pre-dotfiles first.
#   ./install.sh            link files
#   ./install.sh --deps     also install Homebrew packages and oh-my-zsh with its plugins
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"

if [[ "${1:-}" == "--deps" ]]; then
    command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }
    brew bundle --file="$repo/Brewfile"
    [[ -d ~/.oh-my-zsh ]] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins"
    for p in zsh-users/zsh-autosuggestions zsh-users/zsh-syntax-highlighting zdharma-continuum/fast-syntax-highlighting; do
        [[ -d "$custom/${p#*/}" ]] || git clone --depth 1 "https://github.com/$p" "$custom/${p#*/}"
    done
fi

cd "$repo/home"
find . -type f | while read -r f; do
    src="$repo/home/${f#./}"
    dst="$HOME/${f#./}"
    [[ "$(readlink "$dst" 2>/dev/null)" == "$src" ]] && continue
    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" || -L "$dst" ]]; then
        mv "$dst" "$dst.pre-dotfiles"
        echo "backed up $dst"
    fi
    ln -s "$src" "$dst"
    echo "linked $dst"
done
chmod 700 "$HOME/.local/bin/totp" 2>/dev/null || true
