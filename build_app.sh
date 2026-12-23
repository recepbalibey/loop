#!/bin/bash
# Builds Loop.app — a real, launchable macOS app bundle — from the SwiftPM package.
# Run this any time after changing source; it produces Loop.app in this directory.
set -euo pipefail
cd "$(dirname "$0")"

# Command Line Tools ship the macOS 27 SDK without the macro plugins SwiftUI and
# Swift Testing need (those come with full Xcode), so use a 26.x SDK if there is one.
if [ -z "${SDKROOT:-}" ] && [ "$(xcode-select -p)" = "/Library/Developer/CommandLineTools" ]; then
  SDK="$(ls -d /Library/Developer/CommandLineTools/SDKs/MacOSX26.*.sdk 2>/dev/null | sort -V | tail -1 || true)"
  if [ -n "$SDK" ]; then export SDKROOT="$SDK"; fi
fi

APP_NAME="Loop"
APP_BUNDLE="$APP_NAME.app"

echo "Building release binary..."
swift build --build-system native -c release "$@"

echo "Assembling $APP_BUNDLE..."
rm -rf "$APP_BUNDLE"
mkdir -p "$APP_BUNDLE/Contents/MacOS"
mkdir -p "$APP_BUNDLE/Contents/Resources"

cp ".build/release/$APP_NAME" "$APP_BUNDLE/Contents/MacOS/$APP_NAME"
cp "Resources/AppIcon.icns" "$APP_BUNDLE/Contents/Resources/AppIcon.icns"
cp "Packaging/Info.plist" "$APP_BUNDLE/Contents/Info.plist"

echo "Ad-hoc signing..."
codesign --force --deep --sign - "$APP_BUNDLE"

# Refresh macOS app lookup after replacing or moving the bundle. Notification
# Center otherwise can accept delivery records but drop their visible alerts.
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$(pwd)/$APP_BUNDLE"

echo "Done: $(pwd)/$APP_BUNDLE"
