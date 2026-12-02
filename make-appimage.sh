#!/bin/sh

set -eu

ARCH=$(uname -m)
export ARCH
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=https://github.com/user-attachments/assets/260ddefb-a3f1-4e5c-bfff-48fb527a4e48
export DESKTOP=DUMMY
export MAIN_BIN=claude

# Deploy dependencies
quick-sharun ./AppDir/bin/*
echo 'DISABLE_AUTOUPDATER=1' >> ./AppDir/.env
echo 'Terminal=true' >> ./AppDir/claude.desktop

# Additional changes can be done in between here

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
quick-sharun --simple-test ./dist/*.AppImage
