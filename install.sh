# Maintainer: greeko2030-afk
pkgname=supersonic-client-bin
pkgver=latest
pkgrel=1
pkgdesc="Hyper optimized Minecraft Launcher"
arch=('x86_64')
url="https://github.com/greeko2030-afk/Supersonic-client"
license=('custom')
options=('!strip')
noextract=('supersonic-client.AppImage')
source=("supersonic-client.AppImage::https://github.com/greeko2030-afk/Supersonic-client/releases/download/latest/supersonic-client-linux.AppImage"
        "supersonic-client.png::https://raw.githubusercontent.com/greeko2030-afk/Supersonic-client/main/1000084689.png")
sha256sums=('SKIP' 'SKIP')

package() {
  # Install the AppImage
  install -Dm755 "$srcdir/supersonic-client.AppImage" \
    "$pkgdir/opt/supersonic-client/supersonic-client.AppImage"

  # Lets you run `supersonic-client` from the terminal
  install -d "$pkgdir/usr/bin"
  ln -s /opt/supersonic-client/supersonic-client.AppImage \
    "$pkgdir/usr/bin/supersonic-client"

  # Icon
  install -Dm644 "$srcdir/supersonic-client.png" \
    "$pkgdir/usr/share/pixmaps/supersonic-client.png"

  # App menu shortcut
  install -Dm644 /dev/stdin "$pkgdir/usr/share/applications/supersonic-client.desktop" <<EOF
[Desktop Entry]
Name=Supersonic Client
Comment=Hyper optimized Minecraft Launcher
Exec=supersonic-client
Icon=supersonic-client
Terminal=false
Type=Application
Categories=Game;
EOF
}
