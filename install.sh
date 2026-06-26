#!/usr/bin/env bash
#
# install.sh - Installer for hypr-dots
#
# Copies configuration files into the right places and installs fonts.
# Run this from the repo root after cloning.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No color

info() { echo -e "${GREEN}[*]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }
err()  { echo -e "${RED}[x]${NC} $1"; }

confirm() {
    local prompt="$1"
    local default="${2:-y}"
    if [[ "$default" == "y" ]]; then
        prompt="$prompt [Y/n] "
    else
        prompt="$prompt [y/N] "
    fi
    read -rp "$prompt" answer
    answer="${answer:-$default}"
    [[ "$answer" =~ ^[Yy] ]]
}

backup_if_exists() {
    local target="$1"
    if [[ -e "$target" ]]; then
        local backup="${target}.bak.$(date +%Y%m%d%H%M%S)"
        warn "Backing up existing $(basename "$target") to $(basename "$backup")"
        cp -r "$target" "$backup"
    fi
}

# ---

echo ""
echo "  hypr-dots installer"
echo "  ---"
echo "  This will copy config files into your home directory."
echo "  Existing files will be backed up before overwriting."
echo ""

if ! confirm "Continue with installation?"; then
    echo "Aborted."
    exit 0
fi

echo ""

# 1. QuickShell config
info "Installing QuickShell configuration..."
QUICKSHELL_TARGET="$HOME/.config/quickshell/ii"
mkdir -p "$(dirname "$QUICKSHELL_TARGET")"
backup_if_exists "$QUICKSHELL_TARGET"
cp -r "$SCRIPT_DIR/config/quickshell/ii" "$QUICKSHELL_TARGET"
info "  -> $QUICKSHELL_TARGET"

# 2. Hyprland config
info "Installing Hyprland configuration..."
HYPR_TARGET="$HOME/.config/hypr"

# We copy specific subdirectories and files rather than nuking the whole
# hypr directory, since users may have their own keybinds, monitor configs, etc.
# Custom overlay directory
backup_if_exists "$HYPR_TARGET/custom"
cp -r "$SCRIPT_DIR/config/hypr/custom/"* "$HYPR_TARGET/custom/" 2>/dev/null || true

# Config fragments
for f in hyprland.lua hyprpaper.conf hypridle.conf hyprlock.conf colors.conf colors.lua custom.lua functions.lua gestures.lua input.lua workspaces.lua hyprsunset.conf hyprland-gui.lua; do
    if [[ -f "$SCRIPT_DIR/config/hypr/$f" ]]; then
        backup_if_exists "$HYPR_TARGET/$f"
        cp "$SCRIPT_DIR/config/hypr/$f" "$HYPR_TARGET/$f"
    fi
done

# Subdirectories
for d in assets conf effects hyprland hyprlock scripts; do
    if [[ -d "$SCRIPT_DIR/config/hypr/$d" ]]; then
        backup_if_exists "$HYPR_TARGET/$d"
        cp -r "$SCRIPT_DIR/config/hypr/$d" "$HYPR_TARGET/"
    fi
done
info "  -> $HYPR_TARGET"

# 3. illogical-impulse config
info "Installing illogical-impulse configuration..."
II_TARGET="$HOME/.config/illogical-impulse"
mkdir -p "$II_TARGET"
backup_if_exists "$II_TARGET/config.json"
cp "$SCRIPT_DIR/config/illogical-impulse/config.json" "$II_TARGET/config.json"
info "  -> $II_TARGET/config.json"

# 4. Matugen templates
info "Installing Matugen configuration..."
MATUGEN_TARGET="$HOME/.config/matugen"
mkdir -p "$MATUGEN_TARGET"
backup_if_exists "$MATUGEN_TARGET/config.toml"
cp "$SCRIPT_DIR/config/matugen/config.toml" "$MATUGEN_TARGET/config.toml"
backup_if_exists "$MATUGEN_TARGET/templates"
cp -r "$SCRIPT_DIR/config/matugen/templates" "$MATUGEN_TARGET/"
info "  -> $MATUGEN_TARGET"

# 5. Fonts
info "Installing fonts..."
FONT_TARGET="$HOME/.local/share/fonts/nothing-font"
mkdir -p "$FONT_TARGET"
cp "$SCRIPT_DIR/fonts/nothing-font/"* "$FONT_TARGET/"
fc-cache -f "$FONT_TARGET" 2>/dev/null || true
info "  -> $FONT_TARGET (font cache rebuilt)"

# 6. Wallpaper (optional)
echo ""
if [[ -d "$SCRIPT_DIR/wallpapers" ]] && ls "$SCRIPT_DIR/wallpapers/"* &>/dev/null; then
    if confirm "Copy the included wallpaper(s) to ~/Pictures/wallpapers?" "n"; then
        WALL_TARGET="$HOME/Pictures/wallpapers"
        mkdir -p "$WALL_TARGET"
        cp "$SCRIPT_DIR/wallpapers/"* "$WALL_TARGET/"
        info "Wallpapers copied to $WALL_TARGET"
    else
        info "Skipping wallpaper copy."
    fi
fi

# 7. Monitor config reminder
echo ""
warn "monitors.lua was NOT copied. Your monitor setup is specific to your hardware."
warn "If you want to use the included one, copy it manually:"
warn "  cp $SCRIPT_DIR/config/hypr/monitors.lua ~/.config/hypr/monitors.lua"

# Done
echo ""
info "Installation complete."
info "Reload Hyprland with Super+Shift+R or run: hyprctl reload"
info "QuickShell will pick up the new configuration automatically on next restart."
echo ""
