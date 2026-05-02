#!/bin/bash

# trinity-dotfiles installer

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"

echo "📦 Installing trinity-dotfiles..."

# Backup existing configs
if [ -d "$HOME_DIR/.config/hypr" ]; then
    echo "⚠️  Backing up existing ~/.config/hypr → ~/.config/hypr.bak"
    mv "$HOME_DIR/.config/hypr" "$HOME_DIR/.config/hypr.bak"
fi

if [ -d "$HOME_DIR/.config/waybar" ]; then
    echo "⚠️  Backing up existing ~/.config/waybar → ~/.config/waybar.bak"
    mv "$HOME_DIR/.config/waybar" "$HOME_DIR/.config/waybar.bak"
fi

if [ -d "$HOME_DIR/.config/hyde" ]; then
    echo "⚠️  Backing up existing ~/.config/hyde → ~/.config/hyde.bak"
    mv "$HOME_DIR/.config/hyde" "$HOME_DIR/.config/hyde.bak"
fi

# Copy configs
echo "📝 Copying configs..."
cp -r "$SCRIPT_DIR/.config/hypr" "$HOME_DIR/.config/"
cp -r "$SCRIPT_DIR/.config/waybar" "$HOME_DIR/.config/"
cp -r "$SCRIPT_DIR/.config/hyde" "$HOME_DIR/.config/"

# Copy fonts
if [ -d "$SCRIPT_DIR/.local/share/fonts" ]; then
    echo "🔤 Copying fonts..."
    mkdir -p "$HOME_DIR/.local/share/fonts"
    cp -r "$SCRIPT_DIR/.local/share/fonts/"* "$HOME_DIR/.local/share/fonts/" 2>/dev/null || true
    fc-cache -fv "$HOME_DIR/.local/share/fonts" > /dev/null 2>&1 || echo "   fc-cache skipped (not installed)"
fi

echo ""
echo "✅ Restore complete!"
echo ""
echo "📋 Next steps:"
echo "   1. Install illogical-impulse packages:"
echo "      pacman -S \$(cat $SCRIPT_DIR/packages.txt | tr '\\n' ' ')"
echo "   2. Restart Hyprland (Super+Alt+R or reboot)"
echo ""
