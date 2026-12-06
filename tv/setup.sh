#!/usr/bin/env bash
set -euo pipefail

# Contract: this repo is located at ~/git/privacy-setup
REPO="$HOME/git/privacy-setup"
TV_DIR="$REPO/tv"

if [ ! -d "$TV_DIR" ]; then
  echo "Expected repo at $REPO (contract: ~/git/privacy-setup)" >&2
  exit 1
fi

echo "Installing dependencies..."
sudo apt-get update
sudo apt-get install -y \
  playerctl \
  vainfo \
  intel-media-va-driver

# Optional (uncomment as needed):
# sudo apt-get install -y onboard          # on-screen keyboard for rare text input
# sudo apt-get install -y kdotool          # KDE Wayland window focus helper (if available in your distro)

# Brave browser is not in default Ubuntu repos. Install it separately if needed:
# https://brave.com/linux/

echo "Installing tv-open launcher..."
mkdir -p "$HOME/.local/bin"
ln -sf "$TV_DIR/bin/tv-open" "$HOME/.local/bin/tv-open"

# Ensure ~/.local/bin is in PATH for future sessions
if ! printf '%s' ":$PATH:" | grep -q ":$HOME/.local/bin:"; then
  if [ -f "$HOME/.profile" ] && grep -q '.local/bin' "$HOME/.profile"; then
    :
  else
    printf '\n# Added by tv/setup.sh\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$HOME/.profile"
    echo "Added ~/.local/bin to PATH in ~/.profile (re-login required)."
  fi
fi

# Ensure ~/.local/bin is in PATH for KDE Plasma sessions
mkdir -p "$HOME/.config/plasma-workspace/env"
cat > "$HOME/.config/plasma-workspace/env/path-local-bin.sh" << 'SH'
export PATH="$HOME/.local/bin:$PATH"
SH
chmod +x "$HOME/.config/plasma-workspace/env/path-local-bin.sh"

echo "Linking TV desktop entries..."
mkdir -p "$HOME/.local/share/applications"
ln -sf "$TV_DIR"/desktop-tv/tv-*.desktop "$HOME/.local/share/applications/"

echo "Linking TV icons (if any)..."
mkdir -p "$HOME/.local/share/icons/hicolor/scalable/apps"
for icon in "$TV_DIR"/desktop-tv/icons/*.{svg,png}; do
  [ -e "$icon" ] || continue
  ln -sf "$icon" "$HOME/.local/share/icons/hicolor/scalable/apps/$(basename "$icon")"
done

echo
echo "Done."
echo "Next steps:"
echo "  - Add icons to: $TV_DIR/desktop-tv/icons/ (see icons/README.md)"
echo "  - Adjust HBO URL in: $TV_DIR/desktop-tv/tv-hbo.desktop"
echo "  - Create home page at: ~/tv-home/index.html (or update tv-home.desktop)"
echo "  - In KDE System Settings -> Shortcuts, assign global shortcuts to the TV desktop entries"
echo "  - Verify: brave://gpu, brave://components (Widevine), and playerctl -l while media plays"
