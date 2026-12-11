#!/bin/sh

# Go to the folder this script lives in, so ./Brewfile etc. are found
cd "$(dirname "$0")"

echo "Setting up your Mac..."

# Check if Xcode Command Line Tools are installed
if ! xcode-select -p &>/dev/null; then
  echo "Xcode Command Line Tools not found. Installing..."
  xcode-select --install
else
  echo "Xcode Command Line Tools already installed."
fi

# Check for Oh My Zsh and install if we don't have it
# RUNZSH=no keeps it from dropping you into a new shell mid-script;
# KEEP_ZSHRC=yes stops it touching .zshrc (we symlink our own below).
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes /bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/HEAD/tools/install.sh)"
fi

# Check for Homebrew and install if we don't have it
if test ! $(which brew); then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Persist brew on PATH for future shells (.zprofile loads before .zshrc on login)
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Back up existing .zshrc (if it exists as a real file) and symlink the dotfiles version
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
  mv "$HOME/.zshrc" "$HOME/.zshrc.backup"
fi
ln -sf "$HOME/.dotfiles/.zshrc" "$HOME/.zshrc"

# Same for the Powerlevel10k prompt config
if [ -f "$HOME/.p10k.zsh" ] && [ ! -L "$HOME/.p10k.zsh" ]; then
  mv "$HOME/.p10k.zsh" "$HOME/.p10k.zsh.backup"
fi
ln -sf "$HOME/.dotfiles/.p10k.zsh" "$HOME/.p10k.zsh"

# Same for the git config
if [ -f "$HOME/.gitconfig" ] && [ ! -L "$HOME/.gitconfig" ]; then
  mv "$HOME/.gitconfig" "$HOME/.gitconfig.backup"
fi
ln -sf "$HOME/.dotfiles/git/config" "$HOME/.gitconfig"

# Update Homebrew recipes
brew update

# Install all our dependencies with bundle (See Brewfile)
brew bundle --file ./Brewfile

# Install Node (LTS) through fnm; the first install becomes the default
fnm install --lts

# Turn on the leak check for this repo (.githooks/pre-push). It reads its
# private word list from ~/.config/git/private-patterns (local only).
git -C "$HOME/.dotfiles" config core.hooksPath .githooks

# Create a projects directory
mkdir -p "$HOME/repos"

# macOS preferences are NOT applied automatically: .macos clears the Dock,
# remaps Cmd+Space and restarts Dock/Finder. Review it, then run it yourself.
echo "Done. To apply macOS preferences, review .macos, then run: bash ~/.dotfiles/.macos"
