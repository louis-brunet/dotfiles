#!/usr/bin/env bash

set -e

ORCA_APPIMAGE_PATH="$HOME/.local/bin/orca.AppImage"
ORCA_DESKTOP_FILE="$HOME/.local/share/applications/orca-ide.desktop"
ORCA_ICON_PATH="$HOME/.local/share/icons/hicolor/512x512/apps/orca-ide.png"

case "$(uname -m)" in
x86_64) ORCA_ASSET="orca-linux.AppImage" ;;
aarch64 | arm64) ORCA_ASSET="orca-linux-arm64.AppImage" ;;
*)
    echo "unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

mkdir -p "$(dirname "$ORCA_APPIMAGE_PATH")"

# Download to a temp file first so a failed download does not clobber an existing install.
tmp_path="${ORCA_APPIMAGE_PATH}.downloading"
curl --fail --location --silent --show-error \
    --output "$tmp_path" \
    "https://github.com/stablyai/orca/releases/latest/download/$ORCA_ASSET"

mv "$tmp_path" "$ORCA_APPIMAGE_PATH"
chmod +x "$ORCA_APPIMAGE_PATH"

# GNOME only pins installed .desktop launchers, so extract Orca's and point it at the stable AppImage path.
mkdir -p "$(dirname "$ORCA_DESKTOP_FILE")" "$(dirname "$ORCA_ICON_PATH")"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

(
    cd "$tmp_dir"
    "$ORCA_APPIMAGE_PATH" --appimage-extract orca-ide.desktop >/dev/null
    "$ORCA_APPIMAGE_PATH" --appimage-extract usr/share/icons/hicolor/512x512/apps/orca-ide.png >/dev/null
)

cp "$tmp_dir/squashfs-root/usr/share/icons/hicolor/512x512/apps/orca-ide.png" "${ORCA_ICON_PATH}.tmp"
mv "${ORCA_ICON_PATH}.tmp" "$ORCA_ICON_PATH"

sed \
    -e "s|^Exec=.*|Exec=\"$ORCA_APPIMAGE_PATH\" %U|" \
    -e "s|^Icon=.*|Icon=$ORCA_ICON_PATH|" \
    "$tmp_dir/squashfs-root/orca-ide.desktop" > "${ORCA_DESKTOP_FILE}.tmp"
mv "${ORCA_DESKTOP_FILE}.tmp" "$ORCA_DESKTOP_FILE"

echo "✅ installed Orca to $ORCA_APPIMAGE_PATH"
