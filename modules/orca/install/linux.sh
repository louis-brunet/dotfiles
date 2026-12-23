#!/usr/bin/env bash

set -e

ORCA_APPIMAGE_PATH="$HOME/.local/bin/orca.AppImage"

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

echo "✅ installed Orca to $ORCA_APPIMAGE_PATH"
