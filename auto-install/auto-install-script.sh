#!/bin/bash

# Exit immediately if any command fails
set -e

echo "🚀 Updating system packages..."
sudo dnf update -y

echo "📦 Installing core utilities and terminal tools..."
sudo dnf install -y git stow fastfetch kitty dnf-plugins-core

echo "🌀 Enabling yalter/niri COPR repository..."
sudo dnf copr enable -y yalter/niri

echo "💎 Installing Niri Window Manager and Noctalia Shell..."
sudo dnf install -y niri noctalia

echo "🎨 Fetching JetBrains Mono Nerd Font..."
FONT_DIR="$HOME/.local/share/fonts"
mkdir -p "$FONT_DIR"
curl -fLo ~/JetBrainsMono.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o ~/JetBrainsMono.zip -d "$FONT_DIR"
rm ~/JetBrainsMono.zip
fc-cache -fv

echo "🔗 Applying dotfiles..."
cd "$(dirname "$0")"
stow bash fastfetch kitty niri noctalia fish

echo "✅ All applications and fonts installed successfully!"
