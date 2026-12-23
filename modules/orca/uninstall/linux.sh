#!/usr/bin/env bash

set -e

rm --verbose --force \
    "$HOME/.local/bin/orca.AppImage" \
    "$HOME/.local/share/applications/orca-ide.desktop" \
    "$HOME/.local/share/icons/hicolor/512x512/apps/orca-ide.png"
