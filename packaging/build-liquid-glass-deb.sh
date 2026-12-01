#!/usr/bin/env bash
# Builds plank-reloaded (with the Liquid Glass themes) as a .deb package.
# Tested on Ubuntu 24.04 / Linux Mint 22. Run from anywhere inside the repository:
#
#   sudo apt install meson ninja-build valac libgtk-3-dev libgee-0.8-dev libbamf3-dev \
#        libwnck-3-dev libgnome-menu-3-dev libcanberra-dev libdbusmenu-gtk3-dev \
#        libx11-dev libxi-dev libxfixes-dev libgdk-pixbuf-2.0-dev gettext \
#        desktop-file-utils appstream libglib2.0-dev-bin libcairo2-dev dpkg-dev
#   ./packaging/build-liquid-glass-deb.sh [revision]      # default revision: liquidglass1
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REVISION="${1:-liquidglass1}"
ARCH="$(dpkg --print-architecture)"
MULTIARCH="$(dpkg-architecture -qDEB_HOST_MULTIARCH)"
BASE_VERSION="$(sed -n "s/.*version: *'\([0-9.]*\)'.*/\1/p" "$REPO/meson.build" | head -1)"
VERSION="${BASE_VERSION}-1+${REVISION}"
WORK="$REPO/build-deb"
STAGE="$WORK/stage"
PKG="$WORK/pkg/plank-reloaded"

rm -rf "$WORK"
mkdir -p "$STAGE" "$PKG"

meson setup "$WORK/build" "$REPO" --prefix=/usr -D enable-apport=false -D production-release=true
meson compile -C "$WORK/build"
meson install -C "$WORK/build" --destdir="$STAGE"

cp -r "$STAGE"/* "$PKG"/
cp -r "$REPO/DEBIAN" "$PKG/DEBIAN"

# control file: current arch and version, and the runtime libraries this build links against
sed -i \
  -e "s/^Architecture: .*/Architecture: ${ARCH}/" \
  -e "s/^Version: .*/Version: ${VERSION}/" \
  -e "s/^Depends: .*/Depends: bamfdaemon, libgee-0.8-2, libgnome-menu-3-0, libwnck-3-0, libcanberra0t64 | libcanberra0, libdbusmenu-glib4, libdbusmenu-gtk3-4, libc6/" \
  -e "s/^Description: .*/Description: Elegant and simple dock (with Liquid Glass theme)/" \
  "$PKG/DEBIAN/control"

DOC="$PKG/usr/share/doc/plank-reloaded"
mkdir -p "$DOC"
mv "$PKG/DEBIAN/changelog" "$DOC/changelog.Debian"
mv "$PKG/DEBIAN/copyright" "$DOC/copyright"
gzip -9n "$DOC/changelog.Debian" "$PKG/usr/share/man/man1/plank.1"

strip --strip-unneeded "$PKG/usr/bin/plank" "$PKG/usr/lib/${MULTIARCH}/libplank.so.1.0.0"
find "$PKG/usr/lib/${MULTIARCH}/plank/docklets" -name '*.so' -exec strip --strip-unneeded {} \;

chmod 755 "$PKG/DEBIAN"
find "$PKG" -type d -exec chmod 755 {} \;

OUT="$REPO/plank-reloaded_${VERSION}_${ARCH}.deb"
dpkg-deb --build --root-owner-group "$PKG" "$OUT"
echo
echo "Built: $OUT"
