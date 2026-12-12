#!/usr/bin/env bash
# Supersonic Client ইনস্টলার (CachyOS / Arch Linux)
set -euo pipefail

REPO="greeko2030-afk/Supersonic-client"
APP="supersonic-client"
APPIMAGE_URL="https://github.com/${REPO}/releases/download/latest/${APP}-linux.AppImage"
ICON_URL="https://raw.githubusercontent.com/${REPO}/main/1000084689.png"

BIN_DIR="$HOME/.local/bin"
APP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"
TARGET="$BIN_DIR/$APP.AppImage"

uninstall() {
  rm -f "$TARGET" "$APP_DIR/$APP.desktop" "$ICON_DIR/$APP.png"
  command -v update-desktop-database >/dev/null && update-desktop-database "$APP_DIR" || true
  echo "✔ $APP আনইনস্টল হয়েছে।"
  exit 0
}

[[ "${1:-}" == "--uninstall" ]] && uninstall

if ! command -v curl >/dev/null 2>&1; then
  echo "curl পাইনি, ইনস্টল করছি (sudo লাগবে)..."
  sudo pacman -S --needed --noconfirm curl
fi

mkdir -p "$BIN_DIR" "$APP_DIR" "$ICON_DIR"

echo "→ AppImage ডাউনলোড হচ্ছে..."
curl -fL --progress-bar "$APPIMAGE_URL" -o "$TARGET"
chmod +x "$TARGET"

echo "→ আইকন ডাউনলোড হচ্ছে..."
curl -fsSL "$ICON_URL" -o "$ICON_DIR/$APP.png" || echo "  (আইকন পাওয়া যায়নি, বাদ দিলাম)"

cat > "$APP_DIR/$APP.desktop" <<EOF
[Desktop Entry]
Name=Supersonic Client
Comment=Hyper optimized Minecraft Launcher
Exec=$TARGET
Icon=$ICON_DIR/$APP.png
Terminal=false
Type=Application
Categories=Game;
EOF

command -v update-desktop-database >/dev/null && update-desktop-database "$APP_DIR" || true

echo "✔ ইনস্টল শেষ! অ্যাপ মেনুতে 'Supersonic Client' খুঁজুন।"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "ℹ $BIN_DIR আপনার PATH-এ নেই; টার্মিনাল থেকে চালাতে পুরো path ব্যবহার করুন।" ;;
esac
